package equipment.view.ui
{
   import equipment.data.SmeltData;
   import equipment.view.ui.artison.ArtisonUI;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EquipmentMainUI extends UISprite
   {
      
      public static const EVENT_STOP_TIMER:String = "EVENT_STOP_TIMER";
      
      private var _bg:UISkin;
      
      private var _smeltDescUI:SmeltDescUI;
      
      private var _ringSmelt:SmeltPanelUI;
      
      private var _magicSmelt:SmeltPanelUI;
      
      private var _artisonUI:ArtisonUI;
      
      private var _smeltInfoSprite:Sprite;
      
      private var _surplusSmeltLabel:Label;
      
      private var _surplusSmeltNum:Label;
      
      private var _artisonLeaveLabel:Label;
      
      private var _artisonLeaveTime:Label;
      
      public var openArtisonBtn:Button;
      
      private var _coolTimeContainer:Sprite;
      
      private var _coolTimeBg:UISkin;
      
      private var _coolTime:Label;
      
      public var coolTimeBtn:Button;
      
      public var introBtn:ImgButton;
      
      public var exchangeBtn:ImgButton;
      
      public var bagBtn:ImgButton;
      
      private var _exitBtn:ImgButton;
      
      public var clickBtnHandlerFun:Function;
      
      public var artisonLeaveFun:Function;
      
      private var _artisonLeaveCountTimer:CountTimer;
      
      private var _coolTimeCountTimer:CountTimer;
      
      private var _smeltTimesMax:int;
      
      public function EquipmentMainUI()
      {
         var topId:int = 0;
         var topXML:XML = null;
         var topXMLList:XMLList = null;
         super();
         topId = int(Config.TOPLIMIT_SMELT);
         topXML = XmlManager.getXml("top_limit");
         topXMLList = topXML.children().(@id == topId);
         this._smeltTimesMax = int(topXMLList.@topLimit);
         this._bg = UIManager.getUISkin("equipBg");
         this.addChild(this._bg);
         this._smeltDescUI = new SmeltDescUI();
         this._smeltDescUI.x = 30;
         this._smeltDescUI.y = 30;
         this.addChild(this._smeltDescUI);
         this._ringSmelt = new SmeltPanelUI(Globalization.jiezhizhizuo,"ring.png","Ring","ringSmelt");
         this._ringSmelt.x = Core.stgW - 580;
         this._ringSmelt.y = 75;
         this.addChild(this._ringSmelt);
         this._magicSmelt = new SmeltPanelUI(Globalization.moqizhizuo,"magic.png","Magic","magicSmelt");
         this._magicSmelt.x = Core.stgW - 273;
         this._magicSmelt.y = 75;
         this.addChild(this._magicSmelt);
         this._smeltInfoSprite = new Sprite();
         this._smeltInfoSprite.x = 36;
         this._smeltInfoSprite.y = 372;
         this.addChild(this._smeltInfoSprite);
         this._artisonLeaveLabel = new Label(Globalization.likaishijian,TextFormatLib.format_0xFFF600_14px);
         this._artisonLeaveLabel.x = 0;
         this._artisonLeaveLabel.y = 0;
         this._smeltInfoSprite.addChild(this._artisonLeaveLabel);
         this._artisonLeaveTime = new Label("",TextFormatLib.white_14px);
         this._artisonLeaveTime.x = this._artisonLeaveLabel.width;
         this._artisonLeaveTime.y = 0;
         this._smeltInfoSprite.addChild(this._artisonLeaveTime);
         this._surplusSmeltLabel = new Label(Globalization.getString("equipment.68"),TextFormatLib.greenNormal_12px);
         this._surplusSmeltLabel.x = 0;
         this._surplusSmeltLabel.y = 22;
         this._smeltInfoSprite.addChild(this._surplusSmeltLabel);
         this._surplusSmeltNum = new Label("",TextFormatLib.white_12px);
         this._surplusSmeltNum.x = this._surplusSmeltLabel.width;
         this._surplusSmeltNum.y = 22;
         this._smeltInfoSprite.addChild(this._surplusSmeltNum);
         this.openArtisonBtn = new Button(Globalization.kaiqigongjiang,null,80,UIManager.getMultiUISkin("btn_normal"));
         this.openArtisonBtn.x = 200;
         this.openArtisonBtn.y = 5;
         this.openArtisonBtn.width = 80;
         this.openArtisonBtn.visible = false;
         this._smeltInfoSprite.addChild(this.openArtisonBtn);
         this.openArtisonBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._coolTimeContainer = new Sprite();
         this._coolTimeContainer.x = Core.stgW - 400;
         this._coolTimeContainer.y = 408;
         this.addChild(this._coolTimeContainer);
         this._coolTimeBg = UIManager.getUISkin("text_bg_2");
         this._coolTimeBg.y = 25;
         this._coolTimeBg.width = 240;
         this._coolTimeBg.height = 26;
         this._coolTimeContainer.addChild(this._coolTimeBg);
         this._coolTime = new Label(Globalization.keronglian,TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727],true);
         this._coolTime.y = 28;
         this._coolTime.autoSize = "center";
         this._coolTime.width = 240;
         this._coolTimeContainer.addChild(this._coolTime);
         this.coolTimeBtn = new Button("",null,15,UIManager.getMultiUISkin("btn_CD"));
         this.coolTimeBtn.x = this._coolTime.x + this._coolTime.width + 2;
         this.coolTimeBtn.y = 5;
         this.coolTimeBtn.width = 15;
         this.coolTimeBtn.height = 15;
         this.coolTimeBtn.visible = false;
         this._coolTimeContainer.addChild(this.coolTimeBtn);
         this.coolTimeBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.introBtn = new ImgButton(UIManager.getMultiUISkin("equipmentIntroBtn"));
         this.introBtn.x = Core.stgW - 275;
         this.introBtn.y = -4;
         this.addChild(this.introBtn);
         this.introBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.exchangeBtn = new ImgButton(UIManager.getMultiUISkin("exchangeRingBtn"));
         this.exchangeBtn.x = Core.stgW - 205;
         this.addChild(this.exchangeBtn);
         this.exchangeBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this.bagBtn.x = Core.stgW - 135;
         this.bagBtn.y = 2;
         this.addChild(this.bagBtn);
         this.bagBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._exitBtn = new ImgButton(UIManager.getMultiUISkin("exitArenaBtn"));
         this._exitBtn.x = Core.stgW - 87;
         this._exitBtn.y = 0;
         this.addChild(this._exitBtn);
         this._exitBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._artisonUI = new ArtisonUI();
         this._artisonUI.x = Core.stgW - this._artisonUI.width >> 1;
         this._artisonUI.y = Core.stgH - this._artisonUI.height;
         this.addChild(this._artisonUI);
         this._artisonLeaveCountTimer = new CountTimer();
         this._coolTimeCountTimer = new CountTimer();
      }
      
      public function get ringSmelt() : SmeltPanelUI
      {
         return this._ringSmelt;
      }
      
      public function get magicSmelt() : SmeltPanelUI
      {
         return this._magicSmelt;
      }
      
      public function get artisonUI() : ArtisonUI
      {
         return this._artisonUI;
      }
      
      override public function dispose() : void
      {
         this._ringSmelt.close();
         this._magicSmelt.close();
         super.dispose();
      }
      
      public function adaptionScreen() : void
      {
         this._ringSmelt.x = Core.stgW - 580;
         this._magicSmelt.x = Core.stgW - 273;
         this._coolTimeContainer.x = Core.stgW - 400;
         this.introBtn.x = Core.stgW - 275;
         this.exchangeBtn.x = Core.stgW - 205;
         this.bagBtn.x = Core.stgW - 135;
         this._exitBtn.x = Core.stgW - 87;
         this._artisonUI.x = Core.stgW - this._artisonUI.width >> 1;
         this._artisonUI.y = -this._artisonUI.height + Core.stgH;
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         if(param1.target != this._exitBtn)
         {
            this.clickBtnHandlerFun && this.clickBtnHandlerFun(param1.target);
         }
         else
         {
            if(PopUpCenter.containsWin(ModuleName.module_Equipment_Exchange))
            {
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Equipment_Exchange,ModuleParams.act_Close));
            }
            dispatchEvent(new Event(EVENT_STOP_TIMER));
            GameScene.closeScene(GameScene.MAKEEQUIPMENT);
         }
      }
      
      public function setCommonInfo(param1:SmeltData) : void
      {
         this._surplusSmeltNum.text = StringUtil.substitute(Globalization.ronglianshengyucishu,param1.surplusSmeltTimes,this._smeltTimesMax);
         if(param1.artisonLeaveTime <= 0)
         {
            this._artisonLeaveTime.text = StringUtil.substitute("");
         }
         else
         {
            this._artisonLeaveCountTimer.start(param1.artisonLeaveTime);
            this._artisonLeaveCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.arsitonCountTimeHandler);
            this._artisonLeaveCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.leaveCompleteHandler);
         }
         this.openArtisonBtn.visible = param1.openArtisonNumMax > 0 ? true : false;
         if(param1.smeltCDTime <= 0)
         {
            this._coolTime.text = Globalization.keronglian;
            this._coolTime.textColor = 65280;
            this.coolTimeBtn.visible = false;
            this._coolTimeCountTimer.stop();
         }
         else
         {
            this.coolTimeBtn.visible = true;
            this._coolTimeCountTimer.start(param1.smeltCDTime);
            this._coolTimeCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.coolDownCountTimeHandler);
            this._coolTimeCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.coolTimeCompleteHandler);
         }
      }
      
      private function arsitonCountTimeHandler(param1:Event) : void
      {
         this._artisonLeaveTime.text = StringUtil.substitute(Globalization.gongjianglikaishijian,this._artisonLeaveCountTimer.nextTimeFormat);
      }
      
      private function leaveCompleteHandler(param1:Event) : void
      {
         this.artisonLeaveFun();
      }
      
      private function coolDownCountTimeHandler(param1:Event) : void
      {
         this._coolTime.text = StringUtil.substitute(Globalization.ronglianlengque,this._coolTimeCountTimer.nextTimeFormat);
         this._coolTime.textColor = 16711680;
         this.coolTimeBtn.x = this._coolTime.x + this._coolTime.width + 2;
      }
      
      private function coolTimeCompleteHandler(param1:Event) : void
      {
         this._coolTime.text = Globalization.keronglian;
         this._coolTime.textColor = 65280;
         this.coolTimeBtn.visible = false;
      }
   }
}

