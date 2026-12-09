package mmo.ui.control.page
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import mmo.ui.control.UISkin;
   
   public class StandPageNavigator extends PageNavigator
   {
      
      private var container:Sprite;
      
      public function StandPageNavigator(param1:Number, param2:Number, param3:Vector.<UISkin> = null, param4:Vector.<UISkin> = null)
      {
         super(param3,param4);
         removeChild(page_txt);
         removeChild(page_bg);
         prePage_btn.x = param1 - nextPage_btn.height >> 1;
         prePage_btn.y = 0;
         nextPage_btn.x = param1 - nextPage_btn.height >> 1;
         nextPage_btn.y = param2 + 10;
         this.container = new Sprite();
         this.container.x = 5 + prePage_btn.width;
         this.container.y = 0;
         addChild(this.container);
         var _loc5_:Bitmap = new Bitmap(new BitmapData(param1,param2));
         this.container.addChild(_loc5_);
         this.container.mask = _loc5_;
      }
   }
}

