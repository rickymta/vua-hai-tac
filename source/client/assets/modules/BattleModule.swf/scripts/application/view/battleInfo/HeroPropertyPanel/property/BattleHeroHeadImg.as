package application.view.battleInfo.HeroPropertyPanel.property
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BattleHeroHeadImg extends ImgButton
   {
      
      public var _slotbg:UISkin;
      
      public var _heroImg:Bitmap;
      
      public var url:String;
      
      private var _htid:uint = 10001;
      
      private var isGc:Boolean = false;
      
      public function BattleHeroHeadImg()
      {
         var _loc1_:Vector.<UISkin> = new Vector.<UISkin>();
         _loc1_[0] = SourceManager.instance.getSkinByName("battle_headimg_out");
         _loc1_[1] = SourceManager.instance.getSkinByName("battle_headimg_over");
         _loc1_[2] = SourceManager.instance.getSkinByName("battle_headimg_down");
         super(_loc1_);
         addEventListener(MouseEvent.ROLL_OUT,this.roll_Handler);
         addEventListener(MouseEvent.ROLL_OVER,this.roll_Handler);
         this._heroImg = new Bitmap();
         this._heroImg.x = 2;
         this._heroImg.y = 2;
         this.addChild(this._heroImg);
      }
      
      public function refresh(param1:uint) : void
      {
         var _loc3_:String = null;
         this._htid = param1;
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._htid);
         if(this._htid > 0)
         {
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(this._htid);
            if(_loc3_ != null && _loc3_ != "")
            {
               this.url = UrlManager.getHeroUrl(_loc3_);
               if(Core.dataLib.chkData(this.url))
               {
                  this._heroImg.bitmapData = Core.dataLib.getImgData(this.url);
                  if(this._heroImg.bitmapData)
                  {
                     this._heroImg.width = 46;
                     this._heroImg.height = 46;
                  }
               }
               else
               {
                  Core.dataLib.load([this.url],this.complete_Handler);
               }
            }
         }
      }
      
      private function complete_Handler() : void
      {
         if(this.isGc)
         {
            return;
         }
         this._heroImg.bitmapData = Core.dataLib.getImgData(this.url);
         if(this._heroImg.bitmapData)
         {
            this._heroImg.width = 46;
            this._heroImg.height = 46;
         }
      }
      
      public function reset() : void
      {
         this.filters = [];
         TweenMax.killTweensOf(this);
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
      
      override public function dispose() : void
      {
         this.isGc = true;
         TweenMax.killChildTweensOf(this);
         TweenMax.killTweensOf(this);
         try
         {
            this.unSetToolTip();
         }
         catch(e:*)
         {
         }
         this.filters = [];
         this.removeEventListener(MouseEvent.ROLL_OUT,this.roll_Handler);
         this.removeEventListener(MouseEvent.ROLL_OVER,this.roll_Handler);
         super.dispose();
      }
      
      private function tweenToBig(param1:DisplayObject) : void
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
      
      private function tweenToSmall(param1:DisplayObject) : void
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
      
      public function get htid() : uint
      {
         return this._htid;
      }
      
      private function roll_Handler(param1:MouseEvent) : void
      {
         var _loc2_:GlowFilter = null;
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               _loc2_ = new GlowFilter(16750848,1,6,6,2);
               this.filters = [_loc2_];
               break;
            case MouseEvent.ROLL_OUT:
               this.filters = [];
         }
      }
      
      private function clickImg(param1:MouseEvent) : void
      {
         TweenMax.killTweensOf(this);
         TweenMax.killChildTweensOf(this);
         var _loc2_:GlowFilter = new GlowFilter(16750848,1,6,6,2);
         this.filters = [_loc2_];
      }
   }
}

