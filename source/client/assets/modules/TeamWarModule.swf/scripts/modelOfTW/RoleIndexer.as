package modelOfTW
{
   import display.RoleModelOfTW;
   
   public class RoleIndexer
   {
      
      private var _t1:TeamModelOfTW;
      
      private var _t2:TeamModelOfTW;
      
      private var list:Vector.<RoleModelOfTW>;
      
      public function RoleIndexer()
      {
         super();
         this.list = new Vector.<RoleModelOfTW>();
      }
      
      public function ini(param1:TeamModelOfTW, param2:TeamModelOfTW) : void
      {
         this._t1 = param1;
         this._t2 = param2;
         this.list = this.list.concat(param1.list);
         this.list = this.list.concat(param2.list);
      }
      
      public function indexRoleByid(param1:uint) : RoleModelOfTW
      {
         var _loc2_:uint = this.list.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.list[_loc3_].id == param1)
            {
               return this.list[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
   }
}

