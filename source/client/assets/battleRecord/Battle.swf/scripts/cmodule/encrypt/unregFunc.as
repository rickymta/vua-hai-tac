package cmodule.encrypt
{
   public function unregFunc(param1:int) : void
   {
      if(param1 + 1 == cmodule.encrypt.gstate.funcs.length)
      {
         cmodule.encrypt.gstate.funcs.pop();
      }
   }
}

