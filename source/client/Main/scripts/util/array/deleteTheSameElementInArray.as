package util.array
{
   public function deleteTheSameElementInArray(param1:Array) : Array
   {
      var filterFun:Function = null;
      var arr:Array = param1;
      filterFun = function(param1:*, param2:int, param3:Array):Boolean
      {
         return param2 == param3.indexOf(param1);
      };
      return arr.filter(filterFun,null);
   }
}

