package modelOfTW
{
   import control.WarReuseAbleControler;
   
   public class RoleBuffesOfTW extends WarReuseAbleControler
   {
      
      private var list:Vector.<BuffModelOfTW>;
      
      public function RoleBuffesOfTW()
      {
         super();
         this.list = new Vector.<BuffModelOfTW>();
      }
      
      override public function reset() : void
      {
         super.reset();
         this.removeAllBuff();
      }
      
      public function addBuff(param1:uint) : BuffModelOfTW
      {
         var _loc2_:BuffModelOfTW = this.indexBuff(param1);
         if(_loc2_)
         {
            _loc2_.upCount();
         }
         else
         {
            _loc2_ = new BuffModelOfTW();
            _loc2_.setBuff(param1);
            this.list.push(_loc2_);
         }
         return _loc2_;
      }
      
      public function removeBuff(param1:uint) : BuffModelOfTW
      {
         var _loc2_:BuffModelOfTW = this.indexBuff(param1);
         if(_loc2_)
         {
            _loc2_.lowCount();
            if(_loc2_.count <= 0)
            {
               this.removeBuffFromList(_loc2_.id);
            }
         }
         return _loc2_;
      }
      
      public function indexBuff(param1:uint) : BuffModelOfTW
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.list.length)
         {
            if(this.list[_loc2_].id == param1)
            {
               return this.list[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function removeBuffFromList(param1:uint) : BuffModelOfTW
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.list.length)
         {
            if(this.list[_loc2_].id == param1)
            {
               this.list[_loc2_].dispose();
               return this.list.splice(_loc2_,1)[0];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function removeAllBuff() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.list.length)
         {
            this.list[_loc1_].dispose();
            _loc1_++;
         }
         this.list.length = 0;
      }
   }
}

