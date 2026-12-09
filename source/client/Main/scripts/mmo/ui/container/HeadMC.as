package mmo.ui.container
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class HeadMC extends UISprite
   {
      
      private var headerImg:Bitmap;
      
      private var _url:String;
      
      private var maskMC:Sprite;
      
      public function HeadMC()
      {
         super();
         this.headerImg = new Bitmap();
         addChild(this.headerImg);
         this.maskMC = new Sprite();
         addChild(this.maskMC);
         this.setSize(50,50);
         this.mask = this.maskMC;
         if($hasDefaultSkin)
         {
            this.setSize($defaultWidth,$defaultHeight);
         }
      }
      
      public function addImg(param1:String) : void
      {
         this._url = param1;
         this.headerImg.bitmapData = new BitmapData(10,10);
         if(Core.dataLib.chkData(param1))
         {
            this.headerImg.bitmapData = Core.dataLib.getImgData(param1);
         }
         else
         {
            Core.dataLib.load([param1],this.complete_Handler);
         }
      }
      
      private function complete_Handler() : void
      {
         this.headerImg.bitmapData = Core.dataLib.getImgData(this._url);
      }
      
      private function updateMaskMC(param1:int, param2:int) : void
      {
         this.maskMC.graphics.clear();
         this.maskMC.graphics.beginBitmapFill(new BitmapData(param1,param2));
         this.maskMC.graphics.drawRoundRectComplex(0,0,param1,param2,8,8,8,8);
         this.maskMC.graphics.endFill();
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this.updateMaskMC(param1,param2);
      }
      
      override public function getRectangle() : Rectangle
      {
         return new Rectangle(0,0,this.mask.width,this.mask.width);
      }
   }
}

