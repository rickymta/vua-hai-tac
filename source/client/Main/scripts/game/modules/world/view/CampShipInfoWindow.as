package game.modules.world.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import flash.ui.Mouse;
   import flash.ui.MouseCursor;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.modules.world.mediator.CampShipInfoWindowMediator;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.com.PlayerTxt;
   import game.modules.world.view.com.SlavePanel;
   import game.mvc.AppFacade;
   import game.rooms.RoomsLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.TitleInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.MultiLabel;
   import mmo.ui.control.menu.MenuAdv;
   import mmo.ui.control.pane.TitlePane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import util.Globalization;
   import util.NameTools;
   import util.time.TimeManager;
   
   public class CampShipInfoWindow extends PopUpWindow
   {
      
      public static const myShipState:int = 0;
      
      public static const friendShipState:int = 1;
      
      public static const enemyShipState:int = 2;
      
      private var lbl1:TitleInfo;
      
      private var lbl6:Label;
      
      public var btnMail:Button;
      
      public var btnConquer:Button;
      
      public var btnOrder:Button;
      
      public var btnAttack:Button;
      
      public var btnGoShip:Button;
      
      public var btnChild:Button;
      
      public var btnChange:Button;
      
      private var txtcontent:MultiLabel;
      
      public var state:int;
      
      private var lblHost:PlayerTxt;
      
      private var lblState:TitleInfo;
      
      public var lblSaveState:TitleInfo;
      
      private var lblCamp:TitleInfo;
      
      public var menu:MenuAdv;
      
      private var slavePanel:SlavePanel;
      
      public var data:Object;
      
      public var timers:CountTimer;
      
      private var m:CampShipInfoWindowMediator;
      
      public var portid:*;
      
      private var lastUid:int;
      
      private var lastname:String;
      
      public var isSaveTime:Boolean;
      
      private var pane1:TitlePane;
      
      private var pane2:TitlePane;
      
      private var lblgonghui:TitleInfo;
      
      private var menuarr:Array = [MenuInfo.SHOWINFO,MenuInfo.CHAT_PRIVATE,MenuInfo.ADDFRIEND,MenuInfo.SHIELD];
      
      private var menuarr1:Array = [MenuInfo.SHOWINFO,MenuInfo.CHAT_PRIVATE,MenuInfo.ADDFRIEND,MenuInfo.SHIELD,MenuInfo.RESISTMASTER];
      
      public function CampShipInfoWindow()
      {
         super();
         this.init();
         this.m = new CampShipInfoWindowMediator(null,this);
         this.isLive = true;
      }
      
      public function getCurUid() : int
      {
         return this.data["user"].uid;
      }
      
      private function init() : void
      {
         this.timers = new CountTimer();
         this.pane1 = new TitlePane(Globalization.xiashu);
         addChild(this.pane1);
         this.pane1.setSize(274,100);
         this.pane2 = new TitlePane(Globalization.liuyanbang);
         addChild(this.pane2);
         this.pane2.setSize(274,84);
         this.pane1.x = this.pane2.x = 15;
         this.lbl1 = new TitleInfo(null,null);
         this.lbl1.titleText = Globalization.zhuren;
         this.lblSaveState = new TitleInfo(null,TextFormatLib.format_0xFFED89_12px);
         this.lblSaveState.titleText = Globalization.baohuzhuangtai;
         this.lblCamp = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.lblCamp.titleText = Globalization.suoshuzhenyin;
         this.lbl6 = new Label(Globalization.baohushijian,TextFormatLib.white_12px);
         this.lblState = new TitleInfo(null,TextFormatLib.format_0xFFED89_12px);
         this.lblgonghui = new TitleInfo(null,TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblgonghui);
         this.lblgonghui.titleText = Globalization.getString("Gl.103");
         this.lblState.titleText = Globalization.getString("Gl.104");
         this.lblHost = new PlayerTxt();
         this.lblHost.x = 96;
         this.slavePanel = new SlavePanel();
         this.lblgonghui.infoW = this.lblState.infoW = this.lblCamp.infoW = this.lblSaveState.infoW = this.lbl1.infoW = 250;
         this.btnMail = new Button(Globalization.xieyoujian,null,81);
         this.btnConquer = new Button(Globalization.zhenfu,null,81);
         this.btnOrder = new Button(Globalization.dingdan,null,81);
         this.btnAttack = new Button(Globalization.gongji,null,81);
         this.btnGoShip = new Button(Globalization.jinruzhuchuan,null,81);
         this.btnChild = new Button(Globalization.xiashu,null,81);
         this.btnChange = new Button(Globalization.genggailiuyan,null,81);
         this.txtcontent = new MultiLabel(245,50,TextFormatLib.format_0xfff5ce_12px);
         this.txtcontent.filters = [FilterLib.glow_0x272727];
         this.txtcontent.mouseWheelEnabled = true;
         this.txtcontent.selectable = true;
         addChild(this.btnMail);
         addChild(this.btnConquer);
         addChild(this.btnOrder);
         addChild(this.btnAttack);
         addChild(this.btnGoShip);
         addChild(this.btnChild);
         addChild(this.btnChange);
         addChild(this.txtcontent);
         addChild(this.lbl1);
         addChild(this.lbl6);
         addChild(this.lblCamp);
         addChild(this.lblSaveState);
         addChild(this.lblState);
         addChild(this.lblHost);
         addChild(this.slavePanel);
         titleLabel.defaultTextFormat = new TextFormat("宋体",14,16774606,null,null,true);
         this.titleLabel.mouseEnabled = true;
         this.titleLabel.addEventListener(MouseEvent.ROLL_OVER,function():void
         {
            Mouse.cursor = MouseCursor.BUTTON;
         });
         this.titleLabel.addEventListener(MouseEvent.ROLL_OUT,function():void
         {
            Mouse.cursor = MouseCursor.AUTO;
         });
         this.titleLabel.addEventListener(MouseEvent.CLICK,this.mouseClickLbl);
         this.lblgonghui.x = 5;
         this.lblHost.addEventListener(MouseEvent.CLICK,this.mouseClickLbl);
      }
      
      private function mouseClickLbl(param1:Event) : void
      {
         if(!(param1.currentTarget is PlayerTxt))
         {
            this.lastUid = this.data.user.uid;
            this.lastname = this.data.user.uname;
         }
         else
         {
            this.lastUid = PlayerTxt(param1.currentTarget).uid;
            this.lastname = PlayerTxt(param1.currentTarget).uname;
         }
         if(this.lastUid == MainData.getInstance().userData.uid)
         {
            return;
         }
         var _loc2_:Array = this.menuarr;
         UserBaseInfoGroup.instance.addUserBaseInfo(this.lastUid,this.lastname);
         var _loc3_:Point = this.localToGlobal(new Point(this.mouseX,this.mouseY));
         MenuInfo.show(_loc3_.x,_loc3_.y,this.lastUid,_loc2_);
      }
      
      private function resetAll() : void
      {
         this.lbl1.visible = false;
         this.lbl6.visible = false;
         this.btnMail.visible = false;
         this.btnConquer.visible = false;
         this.btnOrder.visible = false;
         this.btnAttack.visible = false;
         this.btnGoShip.visible = false;
         this.btnChild.visible = false;
         this.btnChange.visible = false;
         this.txtcontent.visible = false;
         this.lblCamp.visible = false;
         this.lblSaveState.visible = false;
         this.lblState.visible = false;
         this.lblHost.visible = false;
         this.pane1.visible = false;
         this.pane2.visible = false;
      }
      
      private function resetPos() : void
      {
         var _loc1_:int = 0;
         switch(this.state)
         {
            case enemyShipState:
               this.txtcontent.visible = true;
               this.btnAttack.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step29);
               this.btnConquer.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23);
               this.lblState.visible = true;
               this.lblCamp.visible = true;
               this.lblSaveState.visible = true;
               this.pane2.visible = true;
               this.lblState.x = this.lblCamp.x = this.lblSaveState.x = 5;
               this.lblCamp.y = 40;
               this.lblgonghui.y = this.lblCamp.y + 32;
               this.lblState.y = this.lblgonghui.y + 32;
               this.lblSaveState.y = this.lblState.y + 32;
               this.pane2.y = this.lblSaveState.y + 35;
               this.txtcontent.y = this.pane2.y + 30;
               this.txtcontent.x = this.pane2.x + 15;
               this.btnAttack.x = 60;
               this.btnAttack.y = 232 + 34;
               this.btnConquer.y = this.btnAttack.y;
               this.btnConquer.x = this.btnAttack.x + 100;
               setSize(305,276 + 35);
               break;
            default:
               this.txtcontent.visible = true;
               this.lblState.visible = true;
               this.lblSaveState.visible = true;
               this.lblHost.visible = true;
               this.lbl1.visible = true;
               this.pane2.visible = true;
               this.pane1.visible = this.slavePanel.visible;
               this.lblgonghui.x = this.lbl1.x = this.lblSaveState.x = this.lblState.x = 5;
               this.lbl1.y = 40;
               this.lblgonghui.y = this.lbl1.y + 32;
               this.lblHost.y = this.lbl1.y + 2;
               if(this.slavePanel.visible)
               {
                  this.pane1.y = this.lblgonghui.y + 32;
                  this.slavePanel.y = this.pane1.y + 30;
                  this.slavePanel.x = this.pane1.x + 20;
                  this.pane1.height = this.slavePanel.height + 45;
               }
               _loc1_ = this.slavePanel.visible ? int(this.pane1.y + this.pane1.height + 15) : int(this.lblgonghui.y + 32);
               this.lblState.y = _loc1_;
               this.lblSaveState.y = this.lblState.y + 32;
               this.pane2.y = this.lblSaveState.y + 35;
               this.txtcontent.y = this.pane2.y + 30;
               this.txtcontent.x = this.pane2.x + 15;
               if(this.state == friendShipState)
               {
                  this.btnMail.visible = true;
                  this.btnConquer.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23);
                  this.btnOrder.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step31);
                  this.btnMail.y = this.btnConquer.y = this.btnOrder.y = this.txtcontent.y + this.txtcontent.height + 10;
                  this.btnMail.x = this.lbl1.x + 25;
                  this.btnConquer.x = this.btnMail.x + 80;
                  this.btnOrder.x = this.btnConquer.x + 80;
                  this.setSize(305,this.btnOrder.y + 40);
               }
               else if(this.state == myShipState)
               {
                  this.btnGoShip.visible = true;
                  this.btnChild.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23);
                  this.btnChange.visible = true;
                  this.btnGoShip.y = this.txtcontent.y + this.txtcontent.height + 10;
                  this.btnChange.y = this.btnChild.y = this.btnGoShip.y;
                  this.btnGoShip.x = 30;
                  this.btnChild.x = this.btnGoShip.x + 80;
                  this.btnChange.x = this.btnChild.x + 80;
                  this.setSize(305,this.btnChange.y + 40);
               }
         }
      }
      
      override public function show(param1:Object) : void
      {
         this.timers.stop();
         this.resetAll();
         AppFacade.instance.registerMediator(this.m);
         this.data = param1;
         var _loc2_:Object = param1["user"];
         if(_loc2_["uid"] == MainData.getInstance().userData.uid)
         {
            _loc2_.uname = NameTools.filterName(_loc2_.uname);
            this.state = myShipState;
         }
         else if(_loc2_["group_id"] == MainData.getInstance().userData.group_id)
         {
            this.state = friendShipState;
         }
         else
         {
            this.state = enemyShipState;
         }
         param1["user"].protect_cdtime = TimeManager.setTimezoneOffset(param1["user"].protect_cdtime * 1000).time / 1000 >> 0;
         if(param1.master.uname)
         {
            param1.master.uname = NameTools.filterMyName(param1.master.uname,param1.master.uid);
         }
         this.refreshData(param1);
      }
      
      public function refreshData(param1:Object) : void
      {
         var _loc2_:Object = param1["user"];
         this.title = "Lv." + _loc2_.level + " " + _loc2_.uname;
         var _loc3_:Object = param1;
         var _loc4_:Number = uint(_loc2_.protect_cdtime) - TimeManager.getInstance().getTime() / 1000;
         if(_loc4_ > 0)
         {
            this.isSaveTime = true;
            this.timers.start(_loc4_);
         }
         else
         {
            this.isSaveTime = false;
            this.lblSaveState.contentText = Globalization.getString("Globalization.254");
         }
         this.txtcontent.text = _loc2_.msg;
         this.lblState.contentText = _loc2_.akt_value;
         this.lastUid = 0;
         this.lblgonghui.contentText = _loc2_.guild_name ? _loc2_.guild_name : "";
         switch(this.state)
         {
            case myShipState:
               this.slavePanel.show(param1["vassal"],this.mouseClickLbl);
               if(param1.master.uname)
               {
                  this.lblHost.init(param1.master.uid,param1.master.uname);
               }
               else
               {
                  this.lblHost.text("");
               }
               break;
            case friendShipState:
               this.slavePanel.show(param1["vassal"],this.mouseClickLbl);
               if(param1.master.uname)
               {
                  this.lblHost.init(param1.master.uid,param1.master.uname);
               }
               else
               {
                  this.lblHost.text("");
               }
               this.btnConquer.enabled = WordMapUtil.isMoveTown(PortShipScene.portId);
               if(MainData.getInstance().userData.group_id == param1.user.group_id)
               {
                  this.btnOrder.enabled = true;
               }
               else
               {
                  this.btnOrder.enabled = false;
               }
               break;
            case enemyShipState:
               this.slavePanel.visible = false;
               this.lblCamp.contentText = WordMapUtil.typeToCampName(_loc2_.group_id);
               this.btnConquer.enabled = WordMapUtil.isMoveTown(PortShipScene.portId);
               this.btnAttack.enabled = WordMapUtil.isMoveTown(PortShipScene.portId);
         }
         this.lblHost.x = (169 - this.lblHost.width >> 1) + 67;
         this.resetPos();
         if(this.btnConquer.visible)
         {
            if(MainData.getInstance().shipData.available && Boolean(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.CAPTAIN_ROOM)))
            {
               this.btnConquer.visible = MainData.getInstance().userData.curSeaPort == PortShipScene.portId;
            }
            else
            {
               this.btnConquer.visible = false;
            }
         }
         if(this.btnOrder.visible && this.btnOrder.enabled)
         {
            this.btnOrder.visible = _loc2_["order_list"] == 1;
         }
      }
      
      public function getMsg() : String
      {
         return this.txtcontent.text;
      }
      
      public function updateMsg(param1:String) : void
      {
         if(this.btnGoShip.visible)
         {
            this.txtcontent.text = param1;
         }
      }
      
      override public function close() : void
      {
         super.close();
         this.timers.stop();
         AppFacade.instance.removeMediator(CampShipInfoWindowMediator.NAME);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(CampShipInfoWindowMediator.NAME);
         this.m = null;
         super.dispose();
      }
   }
}

