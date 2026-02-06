<?php

namespace App\Console\Commands;

use App\Models\Stock;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Log;

class UpdateStockStatus extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'stocks:update-status';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Update stock status to In-Stock if in_stock_date is today';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        Stock::where('in_stock_date', now()->format('Y-m-d'))
            ->where('status', 'Pending')
            ->update(['status' => 'In-Stock']);

        Log::info('Stock statuses updated.');
    }
}
