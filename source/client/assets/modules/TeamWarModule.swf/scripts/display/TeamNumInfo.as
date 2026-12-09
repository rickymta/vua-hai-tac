package display
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import util.NumberOfImageGenerater;
   
   public class TeamNumInfo extends OneLineCenterBox
   {
      
      public var slashSKin:UISkin;
      
      public var firstNumImg:Bitmap;
      
      public var secondNumImg:Bitmap;
      
      public function TeamNumInfo()
      {
         super();
         this.styleToLine();
         this.lineSpace = 0;
         this.addUI();
      }
      
      public function refreshNum(param1:int = -1, param2:int = -1) : void
      {
         var _loc3_:BitmapData = null;
         if(param1 > -1)
         {
            _loc3_ = NumberOfImageGenerater.generate(param1,NumberOfImageGenerater.TYPE_GONGFANG);
            if(this.firstNumImg.bitmapData != null)
            {
               this.firstNumImg.bitmapData.dispose();
            }
            this.firstNumImg.bitmapData = _loc3_;
         }
         if(param2 > -1)
         {
            _loc3_ = NumberOfImageGenerater.generate(param2,NumberOfImageGenerater.TYPE_SHOUFANG);
            if(this.secondNumImg.bitmapData != null)
            {
               this.secondNumImg.bitmapData.dispose();
            }
            this.secondNumImg.bitmapData = _loc3_;
         }
         this.refresh();
      }
      
      private function addUI() : void
      {
         this.firstNumImg = new Bitmap();
         this.addChild(this.firstNumImg);
         this.slashSKin = UIManager.getUISkin("Slash");
         this.addChild(this.slashSKin);
         this.secondNumImg = new Bitmap();
         this.addChild(this.secondNumImg);
      }
      
      private function removeUI() : void
      {
      }
   }
}

