package townteamfight.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.event.WindowEvent;
   import mx.utils.StringUtil;
   import townteamfight.commands.TownTeamFightCommand;
   import townteamfight.compent.TownTeamMessageItem;
   import townteamfight.compent.TownTeamUserItem;
   import townteamfight.mediator.TownTeamFightMediator;
   import townteamfight.proxy.TownTeamFightProxy;
   import util.Globalization;
   
   public class TownTeamFightWindow extends UISprite implements IModulePart
   {
      
      public var copyName:Label;
      
      public var showHandler:Function;
      
      public var winLable2:Label;
      
      public var rewardBtn:Button;
      
      public var helpBtn:Button;
      
      public var msgList:List;
      
      public var userList:List;
      
      public var msgListSc:ScrollPane;
      
      public var onClose:Function;
      
      public var chatBtn:Button;
      
      public var closeBtn:Button;
      
      public var partnerBtn:ImgButton;
      
      public var formationBtn:ImgButton;
      
      public var stoneBtn:ImgButton;
      
      public var label1:Label;
      
      private var label2:Label;
      
      public var label3:Label;
      
      private var label4:Label;
      
      private var area1:Sprite;
      
      private var area2:Sprite;
      
      private var area3:Sprite;
      
      private var area4:Sprite;
      
      private var uiParent:Sprite;
      
      private var goEffect:MovieClip;
      
      private var flashChatId:uint;
      
      public var msgListText:TextField;
      
      public const msgListTextCoor:Sprite = new Sprite();
      
      private var tf_group:Label;
      
      private var tf_evaluate:Label;
      
      private var btn_key:Button;
      
      public function TownTeamFightWindow()
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:UISprite = null;
         super();
         this.isLive = false;
         this.area1 = addChild(new Sprite()) as Sprite;
         _loc1_ = this.area1.addChild(UIManager.getUISkin("text_bg_17"));
         (_loc1_ as UISkin).setSize(400,36);
         this.winLable2 = this.area1.addChild(new Label("",TextFormatLib.format_0xFFB932_16px,[FilterLib.glow_0x00A8FF])) as Label;
         this.winLable2.x = 200;
         this.winLable2.y = 7;
         this.winLable2.autoSize = TextFieldAutoSize.CENTER;
         this.winLable2.text = "";
         this.area2 = addChild(new Sprite()) as Sprite;
         _loc1_ = this.area2.addChild(UIManager.getUISkin("black_bg4"));
         (_loc1_ as UISkin).setSize(282,85);
         this.msgList = new List(275,18,new ClassFactory(TownTeamMessageItem));
         this.msgList.visible = false;
         this.msgListSc = this.area2.addChild(new ScrollPane(282,85)) as ScrollPane;
         this.msgList.canFouces = false;
         this.msgList.canSelected = false;
         this.msgListText = new TextField();
         this.msgListText.selectable = false;
         this.msgListSc.addToPane(this.msgListTextCoor);
         this.msgListText.width = 275;
         this.msgListText.wordWrap = true;
         this.msgListTextCoor.addChild(this.msgListText);
         this.msgListTextCoor.mouseEnabled = false;
         this.area3 = addChild(new Sprite()) as Sprite;
         _loc1_ = this.area3.addChild(UIManager.getUISkin("text_bg_17"));
         (_loc1_ as UISkin).setSize(400,36);
         this.copyName = this.area3.addChild(new Label("",TextFormatLib.format_0xFFB932_16px,[FilterLib.glow_0x00A8FF])) as Label;
         this.copyName.x = 200;
         this.copyName.y = 7;
         this.copyName.autoSize = TextFieldAutoSize.CENTER;
         this.copyName.text = "";
         this.rewardBtn = addChild(new Button("",null,80,UIManager.getMultiUISkin("TownTeamFightIcon4"))) as Button;
         this.helpBtn = addChild(new Button("",null,80,UIManager.getMultiUISkin("soul_Help_button"))) as Button;
         this.userList = addChild(new List(200,100,new ClassFactory(TownTeamUserItem))) as List;
         this.userList.canFouces = false;
         this.userList.canSelected = false;
         this.area4 = addChild(new Sprite()) as Sprite;
         _loc1_ = this.area4.addChild(UIManager.getUISkin("TownTeamFightIcon1"));
         _loc2_ = this.area4.addChild(new UISprite()) as UISprite;
         this.label3 = _loc2_.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this.label4 = _loc2_.addChild(new Label(Globalization.getString("townteamfight.9"),TextFormatLib.format_0xFFB932_12px)) as Label;
         this.label3.x = 58;
         _loc2_.x = 45;
         _loc2_.y = 22;
         _loc2_.setToolTip(Globalization.getString("townteamfight.31"));
         _loc2_ = this.area4.addChild(new UISprite()) as UISprite;
         this.label1 = _loc2_.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         this.label2 = _loc2_.addChild(new Label(Globalization.getString("townteamfight.8"),TextFormatLib.format_0xFFB932_12px)) as Label;
         this.label1.x = 46;
         _loc2_.x = 5;
         _loc2_.y = 38;
         _loc2_.setToolTip(Globalization.getString("townteamfight.26"));
         this.initKeyUI();
         this.chatBtn = addChild(new Button("",null,80,UIManager.getMultiUISkin("TownTeamFightIcon6"))) as Button;
         this.closeBtn = addChild(new Button("",null,80,UIManager.getMultiUISkin("btn_return"))) as Button;
         this.partnerBtn = addChild(new ImgButton(UIManager.getMultiUISkin("partner"))) as ImgButton;
         this.partnerBtn.setToolTip(Globalization.getString("button.2"),UISprite.RIGHT_MIDDLE);
         this.formationBtn = addChild(new ImgButton(UIManager.getMultiUISkin("formation"))) as ImgButton;
         this.formationBtn.setToolTip(Globalization.getString("button.4"),UISprite.RIGHT_MIDDLE);
         this.stoneBtn = addChild(new ImgButton(UIManager.getMultiUISkin("mainGem"))) as ImgButton;
         this.stoneBtn.setToolTip(Globalization.getString("button.11"),UISprite.RIGHT_MIDDLE);
         this.uiParent = addChild(new Sprite()) as Sprite;
         this.uiParent.mouseEnabled = false;
         this.stageResize();
         AppFacade.instance.registerMediator(new TownTeamFightMediator(TownTeamFightMediator.NAME,this));
         AppFacade.instance.registerProxy(new TownTeamFightProxy(TownTeamFightProxy.NAME));
         AppFacade.instance.registerMultiCommand(TownTeamFightCommand,NoticeConst.CS_TOWN_TEAM_FIGHT_INIT,NoticeConst.CS_TOWN_TEAM_FIGHT_KICK,NoticeConst.TOWN_TEAM_BOX_VIEW_FIGHTING_END,NoticeConst.CS_TOWNFIGHT_CARDINFO,NoticeConst.CS_TOWNFIGHT_DIRECTLYPASSCOPY,NoticeConst.CS_TOWNFIGHT_KEYINFO);
      }
      
      private function initKeyUI() : void
      {
         var _loc1_:UISprite = new UISprite();
         var _loc2_:UISkin = UIManager.getUISkin("black_bg4");
         _loc1_.addChild(_loc2_);
         _loc2_.setSize(190,130);
         this.addChild(_loc1_);
         this.tf_group = new Label("",TextFormatLib.format_0xffffff_14px);
         _loc1_.addChild(this.tf_group);
         this.tf_group.y = 0;
         this.tf_group.width = 190;
         this.tf_group.autoSize = TextFieldAutoSize.CENTER;
         this.btn_key = new Button(Globalization.getString("townTeamFight.1"),null,70);
         _loc1_.addChild(this.btn_key);
         this.btn_key.x = 60;
         this.btn_key.y = 45;
         this.btn_key.addEventListener(MouseEvent.CLICK,this.onBtnKeyHandler);
         this.tf_evaluate = new Label("",TextFormatLib.format_0x00a8ff_14px);
         this.tf_evaluate.y = 25;
         _loc1_.addChild(this.tf_evaluate);
         this.tf_evaluate.width = 190;
         this.tf_evaluate.autoSize = TextFieldAutoSize.CENTER;
         var _loc3_:Label = new Label("",TextFormatLib.format_0x00a8ff_14px);
         _loc1_.addChild(_loc3_);
         _loc3_.y = 25 * 3;
         _loc3_.width = 190;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.htmlText = Globalization.getString("townTeamFight.2");
         _loc3_ = new Label("",TextFormatLib.format_0x00a8ff_14px);
         _loc1_.addChild(_loc3_);
         _loc3_.y = 25 * 4;
         _loc3_.htmlText = Globalization.getString("townTeamFight.3");
         _loc3_.width = 190;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc1_.x = 360;
      }
      
      protected function onBtnKeyHandler(param1:MouseEvent) : void
      {
         var mapid:int;
         var xml:XML;
         var proxy:TownTeamFightProxy = null;
         var copyId:int = 0;
         var event:MouseEvent = param1;
         proxy = AppFacade.instance.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy;
         if(!proxy.isCreator)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("townTeamFight.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(MainData.getInstance().userData.vip < 5)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("townTeamFight.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!proxy.allPass)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("townTeamFight.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         mapid = int(GlobalDataManager.instance.heroInfo.mapid);
         xml = XmlManager.abyss_room.abyss_room.(@townId == mapid)[0];
         copyId = int(xml.@copyId);
         AppFacade.instance.sendNotification(NoticeConst.CS_TOWNFIGHT_DIRECTLYPASSCOPY,{"id":copyId});
      }
      
      public function stageResize() : void
      {
         this.area1.x = (Core.stgW >> 1) - 80;
         this.area1.y = 0;
         this.area2.x = Core.stgW - 282 - 0;
         this.area2.y = 0;
         this.area3.x = (Core.stgW >> 1) - 80;
         this.area3.y = Core.stgH - 40;
         this.area4.x = 95;
         this.area4.y = 95;
         this.userList.x = 10;
         this.userList.y = 170;
         this.chatBtn.x = 10;
         this.chatBtn.y = 105;
         this.closeBtn.x = Core.stgW - 60;
         this.stoneBtn.x = this.closeBtn.x - 60;
         this.formationBtn.x = this.stoneBtn.x - 60;
         this.partnerBtn.x = this.formationBtn.x - 60;
         this.helpBtn.x = this.partnerBtn.x - 60;
         this.rewardBtn.x = this.helpBtn.x - 70;
         this.stoneBtn.y = this.rewardBtn.y = this.helpBtn.y = this.closeBtn.y = this.formationBtn.y = this.partnerBtn.y = Core.stgH - 70;
         this.formationBtn.y -= 5;
         this.rewardBtn.y -= 3;
         this.stoneBtn.y -= 7;
         this.uiParent.x = 0;
         this.uiParent.y = 0;
         this.goEffect && (this.goEffect.x = 1145);
         this.goEffect && (this.goEffect.y = 300);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler();
      }
      
      public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         this.dispatchEvent(new Event(WindowEvent.Window_Close));
      }
      
      override public function dispose() : void
      {
         this.onClose && this.onClose();
         AppFacade.instance.removeMediator(TownTeamFightMediator.NAME);
         AppFacade.instance.removeProxy(TownTeamFightProxy.NAME);
         AppFacade.instance.removeMultiCommand(TownTeamFightCommand,NoticeConst.CS_TOWN_TEAM_FIGHT_INIT,NoticeConst.CS_TOWN_TEAM_FIGHT_KICK,NoticeConst.TOWN_TEAM_BOX_VIEW_FIGHTING_END,NoticeConst.CS_TOWNFIGHT_CARDINFO,NoticeConst.CS_TOWNFIGHT_DIRECTLYPASSCOPY,NoticeConst.CS_TOWNFIGHT_KEYINFO);
         super.dispose();
      }
      
      public function addUi(param1:DisplayObject) : void
      {
         this.removeUi();
         this.uiParent.addChild(param1);
      }
      
      public function removeUi() : void
      {
         while(this.uiParent.numChildren != 0)
         {
            this.uiParent.removeChildAt(0);
         }
      }
      
      public function showGoEffect(param1:Boolean) : void
      {
         if(param1 == (this.goEffect != null))
         {
            return;
         }
         this.goEffect && this.goEffect.stop();
         this.goEffect && removeChild(this.goEffect);
         this.goEffect = null;
         if(!param1)
         {
            return;
         }
         this.goEffect = AssetManager.getMc("TownTeamFightGoEffect");
         addChild(this.goEffect);
         this.stageResize();
      }
      
      public function updateKeyUI() : void
      {
         var _loc1_:TownTeamFightProxy = AppFacade.instance.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy;
         this.tf_group.text = StringUtil.substitute(Globalization.getString("townTeamFight.7"),_loc1_.teamNum);
         this.tf_evaluate.text = StringUtil.substitute(Globalization.getString("townTeamFight.8"),_loc1_.keyScore);
      }
   }
}

