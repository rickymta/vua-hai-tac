package cmodule.encrypt
{
   public function regFunc(param1:Function) : int
   {
      return cmodule.encrypt.gstate.funcs.push(param1) - 1;
   }
}

