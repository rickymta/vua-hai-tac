package newHappybigwheelmodule.mvc.view
{
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BellySlotTips extends UISprite
   {
      
      private var _tipSpt:UISprite;
      
      private var _bgSkin:UISkin;
      
      private var _tipInfoLabel:Label;
      
      private var _iconStr:String;
      
      public function BellySlotTips(param1:String)
      {
         super();
         this._iconStr = param1;
         mouseChildren = false;
         mouseEnabled = false;
         this.initTips();
      }
      
      public function show(param1:Point) : void
      {
         Core.mainView.addChild(this);
         this.x = param1.x;
         this.y = param1.y;
      }
      
      public function setTips(param1:int) : void
      {
         this._tipInfoLabel.text = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.28"),param1);
      }
      
      private function initTips() : void
      {
         this._tipSpt = new UISprite();
         addChild(this._tipSpt);
         this._bgSkin = UIManager.getUISkin("info_bg");
         this._tipSpt.addChild(this._bgSkin);
         this._bgSkin.setSize(180,125);
         this._bgSkin.smoothing = true;
         var _loc1_:Number = Number(this._tipSpt.width);
         var _loc2_:UISkin = UIManager.getUISkin("slot_bg");
         _loc2_.smoothing = true;
         _loc2_.x = _loc1_ - 54;
         _loc2_.y = 6;
         this._tipSpt.addChild(_loc2_);
         _loc2_ = Slot.getQualityBorder(6);
         _loc2_.x = _loc1_ - 54;
         _loc2_.y = 6;
         this._tipSpt.addChild(_loc2_);
         var _loc3_:Icon = new Icon();
         _loc3_.setMask(48,48);
         _loc3_.x = _loc1_ - 54;
         _loc3_.y = 6;
         this._tipSpt.addChild(_loc3_);
         _loc3_.setData(UIManager.getUISkin("icon_Belly_1"));
         _loc2_ = UIManager.getUISkin("slot_mask");
         _loc2_.x = _loc1_ - 54;
         _loc2_.y = 6;
         this._tipSpt.addChild(_loc2_);
         _loc2_.smoothing = true;
         var _loc4_:int = 7;
         var _loc5_:Number = 5;
         _loc5_ = _loc5_ + (this.addItem(Globalization.getString("HappyBigWheelModule.37"),5,_loc5_,TextFormatLib.format_0xFFB932_14px,ItemQualityInfo.getQualityColor(7),false).textHeight + 30);
         this.addItem(Globalization.getString("infoMc.2"),5,_loc5_,TextFormatLib.format_0xFFF5CE_12px);
         _loc5_ += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.3"),_loc4_),50,_loc5_,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(_loc4_)).textHeight + 10;
         this._tipInfoLabel = this.addItem(Globalization.getString("HappyBigWheelModule.28"),5,_loc5_,TextFormatLib.format_0xFFF5CE_12px,0,true);
         _loc5_ += this._tipInfoLabel.textHeight + 10;
         this._bgSkin.setSize(180,_loc5_);
      }
      
      private function addItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         param4.leading = param7;
         var _loc10_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc10_.textColor = param5;
         }
         _loc10_.multiline = param6;
         _loc10_.wordWrap = param6;
         _loc10_.selectable = false;
         if(param6)
         {
            _loc10_.width = param8 ? param9 - 5 : param9 - 10;
         }
         _loc10_.htmlText = param1;
         this._tipSpt.addChild(_loc10_);
         _loc10_.x = param2;
         _loc10_.y = param3;
         _loc10_.height = _loc10_.textHeight;
         return _loc10_;
      }
      
      public function hide() : void
      {
         if(this.parent)
         {
            this.parent.removeChild(this);
         }
      }
   }
}

