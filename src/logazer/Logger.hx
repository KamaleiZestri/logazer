package logazer;

import haxe.PosInfos;

interface Logger 
{
    public function info(v:Dynamic, ?pos:PosInfos):Void;
    public function debug(v:Dynamic, ?pos:PosInfos):Void;
    public function error(v:Dynamic, ?pos:PosInfos):Void;
    public function warn(v:Dynamic, ?pos:PosInfos):Void;
    public function data(v:Dynamic, ?pos:PosInfos):Void;
    public function performance(v:Dynamic, ?pos:PosInfos):Void;
}