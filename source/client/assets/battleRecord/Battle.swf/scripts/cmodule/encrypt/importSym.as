package cmodule.encrypt
{
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.utils.*;
   
   public function importSym(param1:String) : int
   {
      var s:String = param1;
      var res:int = int(cmodule.encrypt.gstate.syms[s]);
      if(!res)
      {
         cmodule.encrypt.log(3,"Undefined sym: " + s);
         return cmodule.encrypt.exportSym(s,cmodule.encrypt.regFunc(function():*
         {
            throw "Undefined sym: " + s;
         }));
      }
      return res;
   }
}

