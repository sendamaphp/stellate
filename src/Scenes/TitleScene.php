<?php

declare(strict_types=1);

namespace App\Scenes;

use Sendama\Engine\Core\Scenes\AbstractScene;
use Sendama\Engine\Core\Input;

/**
 * Title Scene - Entry point with menu and game introduction
 * 
 * This scene demonstrates:
 * - Scene structure and lifecycle
 * - Menu creation and navigation
 * - Scene transitions
 */
class TitleScene extends AbstractScene
{
    private int $selectedOption = 0;
    private array $options = ['Start Mission', 'How to Play', 'Exit'];
    
    public function awake(): void
    {
        // Called when scene is first loaded
    }
    
    public function update(float $deltaTime): void
    {
        // Handle input
        if (Input::isKeyPressed(Input::KEY_UP)) {
            $this->selectedOption = max(0, $this->selectedOption - 1);
        }
        if (Input::isKeyPressed(Input::KEY_DOWN)) {
            $this->selectedOption = min(count($this->options) - 1, $this->selectedOption + 1);
        }
        if (Input::isKeyPressed(Input::KEY_ENTER) || Input::isKeyPressed(Input::KEY_SPACE)) {
            $this->selectOption();
        }
        if (Input::isKeyPressed(Input::KEY_Q)) {
            $this->quit();
        }
    }
    
    public function render(): void
    {
        // Clear screen
        $this->clear();
        
        // Draw title banner
        $this->drawText(25, 4, '╔══════════════════════════════════════════╗');
        $this->drawText(25, 5, '║              S T E L L A T E              ║');
        $this->drawText(25, 6, '║         Quantum Maze Escape               ║');
        $this->drawText(25, 7, '╚══════════════════════════════════════════╝');
        
        // Draw subtitle
        $this->drawText(28, 9, 'Navigate the quantum maze. Find the exit.');
        $this->drawText(30, 10, 'Beware of unstable dimensions...');
        
        // Draw menu
        foreach ($this->options as $index => $option) {
            $prefix = $index === $this->selectedOption ? '> ' : '  ';
            $this->drawText(32, 14 + $index, $prefix . $option);
        }
        
        // Draw controls hint
        $this->drawText(20, 22, '↑↓ Navigate  |  ENTER Select  |  Q Quit');
    }
    
    private function selectOption(): void
    {
        switch ($this->selectedOption) {
            case 0:
                $this->startGame();
                break;
            case 1:
                $this->showHelp();
                break;
            case 2:
                $this->quit();
                break;
        }
    }
    
    public function startGame(): void
    {
        $this->game->loadScene('game');
    }
    
    public function showHelp(): void
    {
        // Could transition to help scene or show modal
        // For now, simple inline help
    }
    
    public function quit(): void
    {
        $this->game->quit();
    }
}
