package game.modules.elementLevelUp.view
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.ElementItem;
   import game.items.framework.templates.Template_Element;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.elementLevelUp.proxy.ElementLevelUpProxy;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class ElementPourExpWindow extends PopUpWindow
   {
      
      public static const EXP_NUM:int = 4;
      
      public static const WIN_NAME:String = "game.modules.elementLevelUp.view.ElementPourExpWindow";
      
      public static const BUY_GEM_EXP:String = "BUY_GEM_EXP";
      
      private var _elementItemId:int;
      
      private var _hid:int;
      
      private var _mainContainer:Sprite;
      
      private var _bg:UISkin;
      
      private var _descBorderBg:UISkin;
      
      private var _elementSlot:Slot;
      
      private var _elementSlotItem:SlotItem;
      
      private var _elementName:Label;
      
      private var _elementQuality:Label;
      
      private var _elementExp:Label;
      
      private var _elementProperty:Label;
      
      private var _elementPropertyDec:Label;
      
      private var _bottomSp:Sprite;
      
      private var _upgradeNeedExp:Label;
      
      private var _expBall:Label;
      
      private var _pourBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _effectMC:MovieClip;
      
      public function ElementPourExpWindow()
      {
         var _loc2_:Label = null;
         super(279,279);
         this.isLive = true;
         this._mainContainer = new Sprite();
         pane.addChild(this._mainContainer);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(270,242);
         _loc1_.alpha = 0;
         this._mainContainer.addChild(_loc1_);
         this._bg = UIManager.getUISkin("group_bg");
         this._bg.setSize(259,170);
         this._bg.x = 4;
         this._mainContainer.addChild(this._bg);
         this._elementName = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,true);
         this._elementName.autoSize = "center";
         this._elementName.width = 160;
         this._elementName.y = 6;
         this._mainContainer.addChild(this._elementName);
         this._descBorderBg = UIManager.getUISkin("descBorder");
         this._descBorderBg.setSize(244,96);
         this._descBorderBg.x = 10;
         this._descBorderBg.y = 30;
         this._mainContainer.addChild(this._descBorderBg);
         this._elementSlot = new Slot();
         this._elementSlot.x = 16;
         this._elementSlot.y = 40;
         this._mainContainer.addChild(this._elementSlot);
         this._elementSlotItem = new SlotItem();
         _loc2_ = new Label(Globalization.getString("gem.20"),TextFormatLib.format_0xFFB932_12px);
         _loc2_.x = 85;
         _loc2_.y = 34;
         this._mainContainer.addChild(_loc2_);
         this._elementQuality = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this._elementQuality.x = 125;
         this._elementQuality.y = 34;
         this._mainContainer.addChild(this._elementQuality);
         var _loc3_:UISkin = UIManager.getUISkin("line2");
         _loc3_.width = 184;
         _loc3_.x = 66;
         _loc3_.y = 54;
         this._mainContainer.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("gem.21"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 85;
         _loc4_.y = 57;
         this._mainContainer.addChild(_loc4_);
         this._elementExp = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px);
         this._elementExp.x = 125;
         this._elementExp.y = 57;
         this._mainContainer.addChild(this._elementExp);
         var _loc5_:UISkin = UIManager.getUISkin("line2");
         _loc5_.width = 184;
         _loc5_.x = 66;
         _loc5_.y = 76;
         this._mainContainer.addChild(_loc5_);
         this._elementProperty = new Label("",TextFormatLib.format_0xE15E07_12px);
         this._elementProperty.x = 85;
         this._elementProperty.y = 80;
         this._mainContainer.addChild(this._elementProperty);
         this._elementPropertyDec = createLabel("",4,130,246,this._mainContainer,"center",TextFormatLib.format_0xFFFFFF_12px);
         this._bottomSp = new Sprite();
         this._bottomSp.y = 176;
         this._mainContainer.addChild(this._bottomSp);
         var _loc6_:Label = new Label(Globalization.getString("gem.22"),TextFormatLib.format_0xFFFFFF_12px);
         _loc6_.x = 12;
         _loc6_.y = 2;
         this._bottomSp.addChild(_loc6_);
         this._upgradeNeedExp = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this._upgradeNeedExp.x = _loc6_.width + _loc6_.x;
         this._upgradeNeedExp.y = 2;
         this._bottomSp.addChild(this._upgradeNeedExp);
         var _loc7_:UISkin = UIManager.getUISkin("elementExpIcon");
         _loc7_.x = 160;
         _loc7_.y = 4;
         this._bottomSp.addChild(_loc7_);
         this._expBall = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this._expBall.x = _loc7_.width + _loc7_.x + 2;
         this._expBall.y = 2;
         this._bottomSp.addChild(this._expBall);
         this._pourBtn = new Button(Globalization.getString("element.13"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._pourBtn.x = 35;
         this._pourBtn.y = 33;
         this._bottomSp.addChild(this._pourBtn);
         this._pourBtn.setTextOffset(0,-1.6);
         this._pourBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._cancelBtn = new Button(Globalization.getString("Globalization.38"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._cancelBtn.x = 150;
         this._cancelBtn.y = 33;
         this._bottomSp.addChild(this._cancelBtn);
         this._cancelBtn.setTextOffset(0,-1.6);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._effectMC = AssetManager.getMc("gemInlayEffect");
         this._effectMC.x = this._elementSlot.x + 25;
         this._effectMC.y = this._elementSlot.y + 25;
         this._effectMC.stop();
         this._effectMC.mouseEnabled = false;
         this._effectMC.mouseChildren = false;
         this._effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
      }
      
      private function setBtnStatus(param1:Button, param2:int) : void
      {
         if(param2 > 0)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param1);
            param1.filters = [];
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param1,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            param1.filters = [FilterLib.enbaleFilter];
         }
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ElementLevelUpProxy = null;
         switch(param1.target)
         {
            case this._pourBtn:
               _loc2_ = AppFacade.instance.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
               if(_loc2_.elementExp <= 0)
               {
                  this.dispatchEvent(new Event(ElementPourExpWindow.BUY_GEM_EXP));
                  this.close();
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_ELEMENT_AUTO_POUR,{
                  "elementId":this._elementItemId,
                  "hid":this._hid
               });
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this._effectMC.parent.removeChild(this._effectMC);
         this._effectMC.gotoAndStop(1);
      }
      
      private function getElementInfo(param1:int, param2:String) : String
      {
         switch(param1)
         {
            case 1:
               return StringUtil.substitute(Globalization.getString("infoMc.96"),param2);
            case 2:
               return StringUtil.substitute(Globalization.getString("infoMc.97"),param2);
            case 3:
               return StringUtil.substitute(Globalization.getString("infoMc.98"),param2);
            case 4:
               return StringUtil.substitute(Globalization.getString("infoMc.99"),param2);
            case 10:
               return StringUtil.substitute(Globalization.getString("infoMc.100"),param2);
            case 11:
               return StringUtil.substitute(Globalization.getString("infoMc.101"),param2);
            default:
               return "";
         }
      }
      
      private function expBallComplete(param1:Bitmap) : void
      {
         param1.parent && param1.parent.removeChild(param1);
         param1 = null;
      }
      
      public function setPourElementInfo(param1:int, param2:int, param3:int) : void
      {
         var _loc8_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:IAffix = null;
         if(param1 == 0)
         {
            return;
         }
         var _loc4_:ElementItem = ItemManager.getInstance().getItemInstanceByID(param1) as ElementItem;
         if(_loc4_ == null)
         {
            return;
         }
         this._elementItemId = param1;
         this._hid = param2;
         this._elementSlotItem.item = _loc4_;
         this._elementSlot.setItem(this._elementSlotItem);
         var _loc5_:Template_Element = _loc4_.template as Template_Element;
         var _loc6_:int = _loc4_.level;
         var _loc7_:int = _loc5_.up_id;
         if(_loc6_ == _loc5_.max_lv)
         {
            _loc8_ = UpgradeManager.instance.getNeedExpBylevel(_loc7_,_loc6_);
         }
         else
         {
            _loc8_ = UpgradeManager.instance.getNeedExpBylevel(_loc7_,_loc6_ + 1);
         }
         var _loc9_:int = _loc8_ - _loc4_.levelExp;
         var _loc10_:int = _loc5_.quality;
         var _loc11_:uint = ItemQualityInfo.getQualityColor(_loc10_);
         var _loc12_:String = MessageReceive.parseColor(_loc11_);
         this._elementName.htmlText = StringUtil.substitute("Lv.{0}  <font color=\'{2}\'>{1}</font>",_loc6_,_loc5_.name,_loc12_);
         this._elementQuality.htmlText = StringUtil.substitute(Globalization.getString("gem.25"),_loc10_,_loc12_);
         this._elementExp.htmlText = StringUtil.substitute("{0}/{1}",_loc4_.levelExp,_loc8_);
         var _loc13_:int = _loc4_ ? _loc4_.level : 1;
         var _loc14_:String = "";
         var _loc15_:uint = 1;
         while(_loc15_ < _loc5_.numProperties + 1)
         {
            _loc18_ = _loc5_["value" + _loc15_] + _loc5_["lv_addValue_" + _loc15_] * (_loc13_ - 1);
            _loc19_ = AffixManager.creatAffix(_loc5_["property" + _loc15_],_loc18_);
            _loc14_ += "" + _loc19_.print() + "\n";
            _loc15_++;
         }
         this._elementProperty.htmlText = _loc14_;
         this._descBorderBg.height = this._elementProperty.y + this._elementProperty.textHeight - 20;
         var _loc16_:int = int(_loc5_.property_value[_loc13_ - 1]);
         var _loc17_:String = NumberHelper.getNumberString(_loc16_ / 100,2);
         this._elementPropertyDec.text = this.getElementInfo(_loc5_.effectType,_loc17_).replace(/\\n/g,"\n");
         this._elementPropertyDec.y = this._descBorderBg.height + this._descBorderBg.y + 4;
         this._bg.height = this._elementPropertyDec.y + this._elementPropertyDec.textHeight + 10;
         this._bottomSp.y = this._bg.height + 4;
         this.height = this._bottomSp.y + this._bottomSp.height + 50;
         this._upgradeNeedExp.text = String(_loc9_);
         this._expBall.text = String(param3);
         if(_loc6_ < _loc5_.max_lv)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._pourBtn);
            this._pourBtn.filters = [];
            this._pourBtn.setToolTip(Globalization.getString("element.9"));
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._pourBtn,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            this._pourBtn.filters = [FilterLib.enbaleFilter];
            this._pourBtn.setToolTip(Globalization.getString("element.10"));
         }
      }
      
      public function playEffect() : void
      {
         this._mainContainer.addChild(this._effectMC);
         this._effectMC.gotoAndPlay(1);
      }
      
      public function expBallToGem() : void
      {
         var _loc2_:Bitmap = null;
         var _loc1_:int = 0;
         while(_loc1_ < EXP_NUM)
         {
            _loc2_ = AssetManager.getImg("grainYellow");
            _loc2_.x = 150;
            _loc2_.y = 130;
            this._mainContainer.addChild(_loc2_);
            TweenMax.to(_loc2_,0.2 + _loc1_ * 0.2,{
               "x":20,
               "y":40,
               "visible":false,
               "onComplete":this.expBallComplete,
               "onCompleteParams":[_loc2_]
            });
            _loc1_++;
         }
      }
      
      public function get elementItemId() : int
      {
         return this._elementItemId;
      }
      
      public function get hid() : int
      {
         return this._hid;
      }
   }
}

