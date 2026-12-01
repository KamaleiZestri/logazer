package logazer;

import haxe.Log;
import haxe.PosInfos;

class LogByTrace implements Logger
{
    public function new() {}

    public function info(v:Dynamic, ?pos:PosInfos)
    {
        print("[INFO] " + Std.string(v), pos);
    }

    public function debug(v:Dynamic, ?pos:PosInfos)
    {
        #if debug
        print("[DEBUG] " + Std.string(v), pos);
        #end
    }

    public function error(v:Dynamic, ?pos:PosInfos)
    {
        print("[ERROR] " + Std.string(v), pos);
    }

    public function warn(v:Dynamic, ?pos:PosInfos)
    {
        print("[WARN] " + Std.string(v), pos);
    }

    public function data(v:Dynamic, ?pos:PosInfos)
    {
        print("[DATA] " + Std.string(v), pos);
    }

    public function performance(v:Dynamic, ?pos:PosInfos)
    {
        print("[PERFORMANCE] " + Std.string(v), pos);
    }

    private inline static function print(s:String, pos:PosInfos)
    {
        #if !no_traces
            var s = Log.formatOutput(s, pos);
            #if js
            js.Browser.console.log(s);
            #elseif sys
            Sys.println(s);
            #else
            trace(s);
            #end
        #end
    }
}
