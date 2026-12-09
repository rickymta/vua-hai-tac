package gemInlay.view
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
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
   
   public class PourExpWindow extends PopUpWindow
   {
      
      public static const EXP_NUM:int = 4;
      
      public static const WIN_NAME:String = "PourExpToGemWindow";
      
      public static const BUY_GEM_EXP:String = "BUY_GEM_EXP";
      
      private var _gemItemId:int;
      
      private var _mainContainer:Sprite;
      
      private var _bg:UISkin;
      
      private var _descBorderBg:UISkin;
      
      private var _gemSlot:Slot;
      
      private var _gemSlotItem:SlotItem;
      
      private var _gemName:Label;
      
      private var _gemQuality:Label;
      
      private var _gemExp:Label;
      
      private var _gemProperty:Label;
      
      private var _gemPropertyDec:Label;
      
      private var _bottomSp:Sprite;
      
      private var _upgradeNeedExp:Label;
      
      private var _expBall:Label;
      
      private var _pourBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _effectMC:MovieClip;
      
      public function PourExpWindow()
      {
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
         this._gemName = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,true);
         this._gemName.autoSize = "center";
         this._gemName.width = 160;
         this._gemName.y = 6;
         this._mainContainer.addChild(this._gemName);
         this._descBorderBg = UIManager.getUISkin("descBorder");
         this._descBorderBg.setSize(244,96);
         this._descBorderBg.x = 10;
         this._descBorderBg.y = 30;
         this._mainContainer.addChild(this._descBorderBg);
         this._gemSlot = new Slot();
         this._gemSlot.x = 16;
         this._gemSlot.y = 40;
         this._mainContainer.addChild(this._gemSlot);
         this._gemSlotItem = new SlotItem();
         var _loc2_:Label = new Label(Globalization.getString("gem.20"),TextFormatLib.format_0xFFB932_12px);
         _loc2_.x = 85;
         _loc2_.y = 34;
         this._mainContainer.addChild(_loc2_);
         this._gemQuality = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px,[FilterLib.glow_0x272727],false);
         this._gemQuality.x = 125;
         this._gemQuality.y = 34;
         this._mainContainer.addChild(this._gemQuality);
         var _loc3_:UISkin = UIManager.getUISkin("line2");
         _loc3_.width = 184;
         _loc3_.x = 66;
         _loc3_.y = 54;
         this._mainContainer.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("gem.21"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 85;
         _loc4_.y = 57;
         this._mainContainer.addChild(_loc4_);
         this._gemExp = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px);
         this._gemExp.x = 125;
         this._gemExp.y = 57;
         this._mainContainer.addChild(this._gemExp);
         var _loc5_:UISkin = UIManager.getUISkin("line2");
         _loc5_.width = 184;
         _loc5_.x = 66;
         _loc5_.y = 76;
         this._mainContainer.addChild(_loc5_);
         this._gemProperty = new Label("",TextFormatLib.format_0xE15E07_12px);
         this._gemProperty.x = 85;
         this._gemProperty.y = 80;
         this._mainContainer.addChild(this._gemProperty);
         this._gemPropertyDec = new Label("",TextFormatLib.format_0xFFFFFF_12px,null,true);
         this._gemPropertyDec.autoSize = "center";
         this._gemPropertyDec.x = 4;
         this._gemPropertyDec.y = 130;
         this._gemPropertyDec.width = 246;
         this._mainContainer.addChild(this._gemPropertyDec);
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
         var _loc7_:UISkin = UIManager.getUISkin("gemExpBall");
         _loc7_.x = 160;
         this._bottomSp.addChild(_loc7_);
         this._expBall = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this._expBall.x = _loc7_.width + _loc7_.x + 2;
         this._expBall.y = 2;
         this._bottomSp.addChild(this._expBall);
         this._pourBtn = new Button(Globalization.getString("gem.23"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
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
         this._effectMC.x = this._gemSlot.x + 25;
         this._effectMC.y = this._gemSlot.y + 25;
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
         switch(param1.target)
         {
            case this._pourBtn:
               if(MainData.getInstance().userData.gem_exp <= 0)
               {
                  this.dispatchEvent(new Event(PourExpWindow.BUY_GEM_EXP));
                  this.close();
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_GEM_AUTO_POUR,this._gemItemId);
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
      
      private function expBallComplete(param1:Bitmap) : void
      {
         param1.parent && param1.parent.removeChild(param1);
         param1 = null;
      }
      
      public function setPourGemInfo(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:IAffix = null;
         if(param1 == 0)
         {
            return;
         }
         var _loc2_:Gem = ItemManager.getInstance().getItemInstanceByID(param1) as Gem;
         if(_loc2_ == null)
         {
            return;
         }
         this._gemItemId = param1;
         this._gemSlotItem.item = _loc2_;
         this._gemSlot.setItem(this._gemSlotItem);
         var _loc3_:Template_Gem = _loc2_.template as Template_Gem;
         var _loc4_:int = int(_loc2_.level);
         var _loc5_:int = int(_loc3_.upgradeID);
         if(_loc4_ == _loc3_.maxLevel)
         {
            _loc6_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc5_,_loc4_));
         }
         else
         {
            _loc6_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc5_,_loc4_ + 1));
         }
         var _loc7_:int = _loc6_ - _loc2_.levelExp;
         var _loc8_:int = int(_loc3_.quality);
         var _loc9_:uint = uint(ItemQualityInfo.getQualityColor(_loc8_));
         var _loc10_:String = MessageReceive.parseColor(_loc9_);
         this._gemName.htmlText = StringUtil.substitute("Lv.{0}  <font color=\'{2}\'>{1}</font>",_loc4_,_loc3_.name,_loc10_);
         this._gemQuality.htmlText = StringUtil.substitute(Globalization.getString("gem.25"),_loc8_,_loc10_);
         this._gemExp.htmlText = StringUtil.substitute("{0}/{1}",_loc2_.levelExp,_loc6_);
         var _loc11_:int = _loc2_ ? int(_loc2_.level) : 1;
         var _loc12_:String = "";
         var _loc13_:uint = 1;
         while(_loc13_ < _loc3_.numProperties + 1)
         {
            _loc15_ = _loc3_["value" + _loc13_] + _loc3_["property" + _loc13_ + "_grow"] * (_loc11_ - 1);
            _loc16_ = AffixManager.creatAffix(_loc3_["property" + _loc13_],_loc15_);
            _loc12_ += "" + _loc16_.print() + "\n";
            _loc13_++;
         }
         this._gemProperty.htmlText = _loc12_;
         this._descBorderBg.height = this._gemProperty.y + this._gemProperty.textHeight - 20;
         this._gemPropertyDec.htmlText = _loc3_.info.replace(/\\n/g,"\n");
         this._gemPropertyDec.y = this._descBorderBg.height + this._descBorderBg.y + 4;
         this._bg.height = this._gemPropertyDec.y + this._gemPropertyDec.textHeight + 10;
         this._bottomSp.y = this._bg.height + 4;
         this.height = this._bottomSp.y + this._bottomSp.height + 50;
         var _loc14_:int = int(MainData.getInstance().userData.gem_exp);
         this._upgradeNeedExp.text = String(_loc7_);
         this._expBall.text = String(_loc14_);
         if(_loc4_ < _loc3_.maxLevel)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._pourBtn);
            this._pourBtn.filters = [];
            this._pourBtn.setToolTip(Globalization.getString("gem.15"));
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._pourBtn,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
            this._pourBtn.filters = [FilterLib.enbaleFilter];
            this._pourBtn.setToolTip(Globalization.getString("gem.10"));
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
      
      public function get gemItemId() : int
      {
         return this._gemItemId;
      }
      
      public function set id(param1:int) : void
      {
         this._gemItemId = param1;
      }
   }
}

