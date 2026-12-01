package logazer;

import haxe.PosInfos;

class LogByNull implements Logger
{
    public function new() {}

    public function info(v:Dynamic, ?pos:PosInfos) {}
    public function debug(v:Dynamic, ?pos:PosInfos) {}
    public function error(v:Dynamic, ?pos:PosInfos) {}
    public function warn(v:Dynamic, ?pos:PosInfos) {}
    public function data(v:Dynamic, ?pos:PosInfos) {}
    public function performance(v:Dynamic, ?pos:PosInfos) {}
}
