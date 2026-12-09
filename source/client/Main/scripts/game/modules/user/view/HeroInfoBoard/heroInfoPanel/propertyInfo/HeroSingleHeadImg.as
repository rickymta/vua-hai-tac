package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import flash.display.Bitmap;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class HeroSingleHeadImg extends UISprite
   {
      
      private var _tid:uint;
      
      private var imgURL:String;
      
      private var backSkin:UISkin;
      
      private var heroImg:Bitmap;
      
      private var SKIN_NAME:String = "headSlot";
      
      public function HeroSingleHeadImg(param1:uint = 0)
      {
         super();
         this.backSkin = UIManager.getUISkin(this.SKIN_NAME);
         this.addChild(this.backSkin);
         this.heroImg = new Bitmap();
         this.addChild(this.heroImg);
         this.tid = param1;
      }
      
      public function reset() : void
      {
         this.tid = 0;
      }
      
      private function loadHeadImg() : void
      {
         this.imgURL = HeroDataUtil.indexHeroSmallHeadImgBytid(this.tid);
         this.imgURL = UrlManager.getHeroUrl(this.imgURL);
         if(Core.dataLib.chkData(this.imgURL))
         {
            this.heroImg.bitmapData = Core.dataLib.getImgData(this.imgURL);
         }
         else
         {
            Core.dataLib.load([this.imgURL],this.onImgLoadComplete);
         }
      }
      
      private function onImgLoadComplete() : void
      {
         this.heroImg && (this.heroImg.bitmapData = Core.dataLib.getImgData(this.imgURL));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.backSkin = null;
         this.heroImg = null;
      }
      
      public function get tid() : uint
      {
         return this._tid;
      }
      
      public function set tid(param1:uint) : void
      {
         this._tid = param1;
         if(this._tid != 0)
         {
            this.loadHeadImg();
         }
         else
         {
            this.heroImg.bitmapData = null;
         }
      }
   }
}

