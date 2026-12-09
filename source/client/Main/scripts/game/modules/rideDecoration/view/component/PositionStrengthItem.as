package game.modules.rideDecoration.view.component
{
   import flash.display.Sprite;
   import game.data.MainData;
   import game.data.rideDecoration.RideDecorationData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.EquipPositionInfo;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PositionStrengthItem extends Sprite
   {
      
      private var _nameLabel:Label;
      
      private var _icon:DragDecorationIcon;
      
      private var _levelLabel:Label;
      
      private var _propertyLabel:Label;
      
      public function PositionStrengthItem()
      {
         super();
         this._nameLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._nameLabel.x = 10;
         this.addChild(this._nameLabel);
         this._icon = new DragDecorationIcon();
         this._icon.y = 21;
         this.addChild(this._icon);
         var _loc1_:UISkin = UIManager.getUISkin("state_strengthen");
         _loc1_.x = -2;
         _loc1_.y = 74;
         this.addChild(_loc1_);
         this._levelLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._levelLabel.x = 18;
         this._levelLabel.y = 75;
         this.addChild(this._levelLabel);
         this._propertyLabel = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px);
         this._propertyLabel.x = -21;
         this._propertyLabel.y = 94;
         this.addChild(this._propertyLabel);
      }
      
      public function initData(param1:int, param2:String = "left") : void
      {
         var _loc7_:Number = NaN;
         var _loc11_:DecorationInfo = null;
         var _loc12_:String = null;
         var _loc3_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc4_:Object = _loc3_.getPositionInfoById(param1);
         var _loc5_:int = (Boolean(_loc4_)) && _loc4_.hasOwnProperty("itemid") ? int(_loc4_["itemid"]) : 0;
         if(_loc5_ == 0)
         {
            this._icon.isShowAdd = false;
            this._icon.id = 0;
            this._icon.positionId = 0;
            this._icon.updateBg(UIManager.getUISkin("decorationPosition" + param1));
            this._icon.addEffect(0);
            this._icon.setData(null);
         }
         else
         {
            this._icon.isShowAdd = true;
            _loc11_ = DecorationManager.getDecorationInfoById(_loc5_);
            this._icon.id = _loc5_;
            this._icon.positionId = param1;
            _loc12_ = UrlManager.getRideDecorationUrl(_loc11_.decorationIcon);
            this._icon.updateBg(Slot.getQualityBorder(_loc11_.decorationQuality));
            this._icon.addEffect(_loc11_.decorationQuality);
            this._icon.setData(_loc12_);
         }
         var _loc6_:EquipPositionInfo = DecorationManager.getPositionInfoById(param1);
         var _loc8_:int = int(_loc4_.level);
         if(param2 == "left")
         {
            this._levelLabel.text = StringUtil.substitute("+{0}",_loc8_);
            _loc7_ = _loc6_.getRatioById(_loc8_);
         }
         else if(_loc6_.isMaxLevel(_loc8_))
         {
            this._icon.dir = "left";
            this._levelLabel.text = StringUtil.substitute("+{0}",_loc8_);
            _loc7_ = _loc6_.getRatioById(_loc8_);
         }
         else
         {
            this._icon.dir = param2;
            this._levelLabel.text = StringUtil.substitute("+{0}",_loc8_ + 1);
            _loc7_ = _loc6_.getRatioById(_loc8_ + 1);
         }
         var _loc9_:Number = Math.ceil(_loc7_ * 10000) / 100;
         var _loc10_:String = NumberHelper.getNumberString(_loc9_,2);
         this._propertyLabel.htmlText = StringUtil.substitute(Globalization.getString("decotation.8"),_loc10_);
         this._nameLabel.text = _loc6_.positionName;
      }
   }
}

