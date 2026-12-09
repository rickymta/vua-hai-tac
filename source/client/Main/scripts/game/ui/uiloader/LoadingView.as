package game.ui.uiloader
{
   import flash.display.Sprite;
   
   public class LoadingView extends Sprite
   {
      
      public var count:int;
      
      public function LoadingView()
      {
         super();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         if(param1)
         {
            this.count += 1;
         }
         else
         {
            --this.count;
         }
         if(this.count <= 0)
         {
            this.count = 0;
            super.visible = false;
         }
         else
         {
            super.visible = true;
         }
      }
      
      override public function get visible() : Boolean
      {
         if(this.parent != null)
         {
            return true;
         }
         return false;
      }
   }
}

