package modelOfTW
{
   import display.IRenderAbleOfTW;
   import mmo.ui.control.UISprite;
   
   public class BuffModelOfTW extends UISprite implements IRenderAbleOfTW
   {
      
      private var _id:uint = 0;
      
      private var _count:int = 0;
      
      public function BuffModelOfTW()
      {
         super();
      }
      
      public function setBuff(param1:uint) : void
      {
         if(this.id == param1)
         {
            this.upCount();
         }
         else
         {
            this._count = 1;
         }
      }
      
      public function removeBuff(param1:uint) : void
      {
         if(this.id == param1)
         {
            this.lowCount();
         }
      }
      
      public function lowCount() : void
      {
         --this._count;
      }
      
      public function upCount() : void
      {
         ++this._count;
      }
      
      public function upDate() : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._count = 0;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get count() : int
      {
         return this._count;
      }
      
      public function set count(param1:int) : void
      {
         this._count = param1;
      }
   }
}

