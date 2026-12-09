package collections.view
{
   import flash.display.DisplayObject;
   import mmo.ui.control.UISprite;
   
   public class ListView extends UISprite
   {
      
      private var space:int = 2;
      
      private var paddingTop:int = 0;
      
      private var paddingLeft:int = 0;
      
      public function ListView()
      {
         super();
      }
      
      public function add(item:DisplayObject) : void
      {
         var lastItem:DisplayObject = null;
         if(this.numChildren > 0)
         {
            lastItem = getChildAt(this.numChildren - 1);
            item.x = this.paddingLeft;
            item.y = lastItem.y + lastItem.height + this.space;
         }
         else
         {
            item.x = this.paddingLeft;
            item.y = 0;
         }
         addChild(item);
      }
   }
}

