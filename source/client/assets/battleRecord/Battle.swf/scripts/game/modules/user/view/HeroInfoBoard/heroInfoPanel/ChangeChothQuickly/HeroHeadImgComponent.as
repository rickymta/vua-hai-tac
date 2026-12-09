package game.modules.user.view.HeroInfoBoard.heroInfoPanel.ChangeChothQuickly
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   
   public class HeroHeadImgComponent extends UISprite
   {
      
      public var _slotbg:UISkin;
      
      public var _heroImg:Bitmap;
      
      private var _id:uint = 10001;
      
      private var _tid:uint = 10001;
      
      private var _selected:Boolean;
      
      private var mouseOverSkin:UISkin;
      
      private var mouseClickSkin:UISkin;
      
      private var url:String;
      
      public function HeroHeadImgComponent(param1:uint, param2:uint)
      {
         super();
         this.graphics.beginFill(16777215,0);
         this.graphics.drawRect(-3,-3,56,56);
         this.graphics.endFill();
         this._tid = param2;
         addEventListener(MouseEvent.MOUSE_OVER,this.roll_Handler);
         addEventListener(MouseEvent.CLICK,this.clickImg);
         var _loc3_:String = HeroDataUtil.indexHeroNameBytid(param2);
         this.mouseOverSkin = UIManager.getUISkin("focus_general");
         this.mouseOverSkin.width = 50;
         this.mouseOverSkin.height = 50;
         this.mouseClickSkin = UIManager.getUISkin("selected_general");
         this.mouseClickSkin.width = 56;
         this.mouseClickSkin.height = 56;
         this.mouseClickSkin.x = -3;
         this.mouseClickSkin.y = -3;
         this._slotbg = UIManager.getUISkin("slot_bg");
         addChild(this._slotbg);
         this._slotbg.width = 50;
         this._slotbg.height = 50;
         this._heroImg = new Bitmap();
         this.addChild(this._heroImg);
         this.refresh(param1);
      }
      
      private function onImgLoadComplete() : void
      {
         if(this._id > 0 && this.url != null)
         {
            this._heroImg && (this._heroImg.bitmapData = Core.dataLib.getImgData(this.url));
         }
         else
         {
            DisplayHelper.removeFromStage(this._heroImg);
         }
      }
      
      private function getHeroHeadImgURL(param1:uint) : String
      {
         var _loc4_:uint = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(param1);
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc4_ = uint(_loc2_.htid);
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_);
            _loc3_ = UrlManager.getHeroUrl(_loc3_);
         }
         return _loc3_;
      }
      
      public function refresh(param1:uint) : void
      {
         this._id = param1;
         this.url = this.getHeroHeadImgURL(param1);
         if(this.url != null && this.url != "")
         {
            if(Core.dataLib.chkData(this.url))
            {
               this._heroImg.bitmapData = Core.dataLib.getImgData(this.url);
            }
            else
            {
               Core.dataLib.load([this.url],this.onImgLoadComplete);
            }
         }
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._id);
         if(_loc2_)
         {
            this.setToolTip("Lv." + _loc2_.level + " " + _loc2_.name);
         }
         else
         {
            this.setToolTip(name);
         }
      }
      
      public function reset() : void
      {
         this.url = "";
         this.filters = [];
         this._selected = false;
         TweenMax.killTweensOf(this);
         DisplayHelper.removeFromStage(this.mouseClickSkin);
         DisplayHelper.removeFromStage(this.mouseOverSkin);
      }
      
      public function enbale() : void
      {
         this.filters = [FilterLib.enbaleFilter];
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function resume() : void
      {
         this.reset();
         this.mouseChildren = true;
         this.mouseEnabled = true;
      }
      
      public function clickState() : void
      {
         this.clickImg();
      }
      
      override public function dispose() : void
      {
         this.reset();
         this.unSetToolTip();
         if(UISprite.toolTip)
         {
            DisplayHelper.removeFromStage(UISprite.toolTip);
         }
         this.url = "";
         if(this._heroImg)
         {
            DisplayHelper.removeFromStage(this._heroImg);
            this._heroImg.bitmapData = null;
         }
         super.dispose();
      }
      
      protected function tweenToBig(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "color":16776960,
               "inner":true,
               "alpha":1,
               "blurX":8,
               "blurY":8,
               "strength":3
            },
            "onComplete":this.tweenToSmall,
            "onCompleteParams":[param1]
         });
      }
      
      protected function tweenToSmall(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "inner":true,
               "blurX":2,
               "blurY":2
            },
            "onComplete":this.tweenToBig,
            "onCompleteParams":[param1]
         });
      }
      
      private function roll_Handler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.MOUSE_OVER:
               if(this.mouseOverSkin.parent == null)
               {
                  this.addChild(this.mouseOverSkin);
               }
               this.addEventListener(MouseEvent.MOUSE_OUT,this.roll_Handler);
               this.removeEventListener(MouseEvent.MOUSE_OVER,this.roll_Handler);
               break;
            case MouseEvent.MOUSE_OUT:
               DisplayHelper.removeFromStage(this.mouseOverSkin);
               this.removeEventListener(MouseEvent.MOUSE_OUT,this.roll_Handler);
               this.addEventListener(MouseEvent.MOUSE_OVER,this.roll_Handler);
               TweenMax.killTweensOf(this);
         }
      }
      
      private function clickImg(param1:MouseEvent = null) : void
      {
         this.removeEventListener(MouseEvent.MOUSE_OUT,this.roll_Handler);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.roll_Handler);
         DisplayHelper.removeFromStage(this.mouseOverSkin);
         this._selected = !this._selected;
         if(this._selected)
         {
            if(this.mouseClickSkin.parent == null)
            {
               this.addChildAt(this.mouseClickSkin,1);
            }
         }
         else
         {
            DisplayHelper.removeFromStage(this.mouseClickSkin);
         }
         TweenMax.killTweensOf(this);
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get tid() : uint
      {
         return this._tid;
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
   }
}

