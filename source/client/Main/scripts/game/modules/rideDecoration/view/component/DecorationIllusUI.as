package game.modules.rideDecoration.view.component
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.rideDecoration.RideDecorationData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.DecorationSuitInfo;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DecorationIllusUI extends Sprite
   {
      
      public static const DECORATIONILLUSUI:String = "DECORATIONILLUSUI";
      
      private var _suitId:int;
      
      private var _showOrderId:int;
      
      public var dragIconArr:Array = [];
      
      private var _isNature:Boolean = false;
      
      public function DecorationIllusUI(param1:int, param2:Boolean)
      {
         super();
         this._suitId = param1;
         this._isNature = param2;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc11_:DecorationInfo = null;
         var _loc12_:DragDecorationIcon = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:IAffix = null;
         var _loc17_:String = null;
         var _loc18_:Label = null;
         this.dragIconArr = [];
         var _loc1_:UISkin = UIManager.getUISkin("NewWorldMineBG");
         _loc1_.setSize(282,152);
         this.addChild(_loc1_);
         var _loc2_:DecorationSuitInfo = DecorationManager.getDecorationSuitInfoById(this._suitId);
         this._showOrderId = _loc2_.showOrder;
         var _loc3_:uint = ItemQualityInfo.getQualityColor(_loc2_.quality);
         var _loc4_:Label = new Label(_loc2_.suitName,TextFormatLib.format_0x00FF00_12px);
         _loc4_.x = 10;
         _loc4_.y = 4;
         _loc4_.textColor = _loc3_;
         this.addChild(_loc4_);
         var _loc5_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc6_:Array = _loc5_.getDecorationIdsBySuitId(this._suitId);
         var _loc7_:int = _loc2_.maxNum;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc11_ = DecorationManager.getDecorationInfoById(_loc2_.decorationIds[_loc8_]);
            _loc12_ = new DragDecorationIcon(Slot.getQualityBorder(_loc11_.decorationQuality));
            _loc12_.x = 10 + _loc8_ % 3 * 56;
            _loc12_.y = 28 + int(_loc8_ / 3) * 55;
            _loc12_.id = _loc2_.decorationIds[_loc8_];
            _loc12_.positionId = _loc11_.equipPosition;
            _loc12_.addEffect(_loc11_.decorationQuality);
            if(!_loc6_ || _loc6_.indexOf(_loc12_.id) == -1)
            {
               _loc12_.setData(UrlManager.getRideDecorationUrl(_loc11_.decorationIcon),false,false);
               _loc12_.filters = [FilterLib.enbaleFilter];
            }
            else
            {
               _loc12_.setData(UrlManager.getRideDecorationUrl(_loc11_.decorationIcon),true,false,true);
               if(this._isNature)
               {
                  _loc12_.addEventListener(MouseEvent.CLICK,this.clickHandler);
               }
               else
               {
                  _loc12_.doubleClickFun = this.doubleClickHandler;
               }
            }
            this.dragIconArr.push(_loc12_);
            this.addChild(_loc12_);
            _loc8_++;
         }
         _loc8_ = 0;
         _loc7_ = int(_loc2_.illusNum.length);
         var _loc9_:Array = _loc2_.illusSort;
         var _loc10_:Array = _loc2_.illusSortValue;
         while(_loc8_ < _loc7_)
         {
            _loc13_ = int(_loc2_.illusNum[_loc8_]);
            _loc14_ = int(_loc9_[_loc8_]);
            _loc15_ = int(_loc10_[_loc8_]);
            _loc16_ = AffixManager.creatAffix(_loc14_,_loc15_);
            _loc17_ = StringUtil.substitute(Globalization.getString("decotation.4"),_loc13_,_loc16_.print());
            if(_loc8_ == 0)
            {
               _loc18_ = new Label(_loc17_,TextFormatLib.format_verdana_0xFFF600_12px);
            }
            else if(_loc8_ == 1)
            {
               _loc18_ = new Label(_loc17_,TextFormatLib.format_0xfab206_12px);
            }
            else
            {
               _loc18_ = new Label(_loc17_,TextFormatLib.format_0xfa3a06_12px);
            }
            if(Boolean(_loc6_) && _loc6_.length >= _loc13_)
            {
               _loc18_.filters = [];
            }
            else
            {
               _loc18_.textColor = 10066329;
            }
            _loc18_.x = 175;
            _loc18_.y = 16 + _loc8_ * 42;
            this.addChild(_loc18_);
            _loc8_++;
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(DECORATIONILLUSUI));
         DragDecorationIcon(param1.currentTarget).showSelect(true);
         var _loc2_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc3_:Array = _loc2_.getDecorationOldIDsNature(this._suitId,param1.currentTarget.id);
         var _loc4_:Array = _loc2_.getDecorationNewIDsNature(this._suitId,param1.currentTarget.id);
         AppFacade.instance.sendNotification(NoticeConst.DECORATIONNATURE,{
            "natureOld":_loc3_,
            "natureNew":_loc4_,
            "id":param1.currentTarget.id,
            "suitId":this._suitId
         });
      }
      
      private function doubleClickHandler(param1:int, param2:int) : void
      {
         var _loc3_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc4_:Object = _loc3_.positionInfo;
         if(_loc4_[param1].itemid == param2)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("decotation.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_EQUIP_DECORATION,{
            "pos":param1,
            "id":param2
         });
      }
      
      public function get showOrderId() : int
      {
         return this._showOrderId;
      }
   }
}

