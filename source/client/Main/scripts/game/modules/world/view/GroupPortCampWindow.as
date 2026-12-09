package game.modules.world.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.com.PortInfoItem;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.TitleInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GroupPortCampWindow extends PopUpWindow
   {
      
      private var listPane:UISprite;
      
      private var lbl1:Label;
      
      private var lbl2:Label;
      
      private var lbl3:Label;
      
      private var lblshili:TitleInfo;
      
      private var lblLevel:TitleInfo;
      
      private var lblCondition:TitleInfo;
      
      private var btngoIn:Button;
      
      private var btnmoveIn:Button;
      
      private var selectInx:int;
      
      private var selectFocus:UISkin;
      
      private var selectedBmp:UISkin;
      
      private var selectPortid:int;
      
      private var bg1:UISkin;
      
      private var bg2:UISkin;
      
      private var bg3:UISkin;
      
      private var isLook:Boolean;
      
      public function GroupPortCampWindow()
      {
         super(315,279);
         this.isLive = true;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         addChildToPane(_loc1_);
         _loc1_.setSize(293,103);
         _loc1_.x = 5;
         this.listPane = new UISprite();
         addToPane(this.listPane);
         this.listPane.y = 15;
         this.listPane.x = 27;
         this.bg1 = UIManager.getUISkin("portPane1");
         this.bg2 = UIManager.getUISkin("portPane2");
         this.bg3 = UIManager.getUISkin("portPane3");
         addChildToPane(this.bg1);
         addChildToPane(this.bg2);
         addChildToPane(this.bg3);
         this.bg1.y = this.bg2.y = this.bg3.y = 86;
         this.bg1.x = this.bg2.x = this.bg3.x = 2;
         this.lblshili = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.lblLevel = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.lblCondition = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.lblshili.titleText = Globalization.suoshuzhenyin;
         this.lblLevel.titleText = Globalization.qianrudengji;
         this.lblCondition.titleText = Globalization.qianrutiaojian;
         this.lblshili.x = this.lblLevel.x = this.lblCondition.x = 5;
         this.lblshili.y = 124;
         this.lblLevel.y = this.lblshili.y + 35;
         this.lblCondition.y = this.lblLevel.y + 35;
         addToPane(this.lblshili);
         addToPane(this.lblLevel);
         addToPane(this.lblCondition);
         this.btngoIn = new Button(Globalization.getString("Gl.106"),null,80);
         this.btnmoveIn = new Button(Globalization.qianru,null,80);
         addToPane(this.btngoIn);
         addToPane(this.btnmoveIn);
         this.btngoIn.x = 210;
         this.btngoIn.y = 128;
         this.btnmoveIn.x = this.btngoIn.x;
         this.btnmoveIn.y = this.btngoIn.y + 30;
         this.selectFocus = UIManager.getUISkin("focus_general");
         this.selectFocus.setSize(70,70);
         this.selectedBmp = UIManager.getUISkin("selected_general");
         this.selectedBmp.setSize(78,78);
         this.selectedBmp.x = -4;
         this.selectedBmp.y = -4;
         this.btngoIn.addEventListener(MouseEvent.CLICK,this.btngoInClick);
         this.btnmoveIn.addEventListener(MouseEvent.CLICK,this.btnmoveInClick);
      }
      
      private function checkMoveInshow() : void
      {
         this.btnmoveIn.visible = true;
         var _loc1_:XML = WordMapUtil.getSeaPortItem(this.selectPortid);
         var _loc2_:XML = WordMapUtil.getSeaPortItem(MainData.getInstance().userData.curSeaPort);
         var _loc3_:int = _loc2_ ? int(_loc2_.@townId) : -1;
         if(MainData.getInstance().userData.group_id != int(_loc1_.@type))
         {
            this.btnmoveIn.visible = false;
         }
         else if(MainData.getInstance().userData.curSeaPort == this.selectPortid)
         {
            this.btnmoveIn.visible = false;
         }
         else if(_loc3_ != int(_loc1_.@townId))
         {
            if(MainData.getInstance().cityData.alreadyGoInTown(int(_loc1_.@townId)))
            {
               this.btnmoveIn.visible = false;
            }
            else
            {
               this.btnmoveIn.visible = false;
            }
         }
         if(this.isLook)
         {
            this.btnmoveIn.visible = false;
         }
      }
      
      private function btnmoveInClick(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc2_:XML = WordMapUtil.getSeaPortItem(this.selectPortid);
         if(WordMapUtil.isMovedLocked())
         {
            _loc3_ = Globalization.getString("Globalization.257");
         }
         var _loc4_:int = MainData.getInstance().userData.last_town_id;
         if(_loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_MOVEINPORT,this.selectPortid);
         close();
      }
      
      private function btngoInClick(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ENTER_SEAPORT,this.selectPortid);
         close();
      }
      
      private function clear() : void
      {
         var _loc1_:UISprite = null;
         while(this.listPane.numChildren > 0)
         {
            _loc1_ = this.listPane.getChildAt(0) as UISprite;
            this.listPane.removeChildAt(0);
            _loc1_.dispose();
         }
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:XML = null;
         var _loc6_:int = 0;
         var _loc7_:PortInfoItem = null;
         this.clear();
         this.isLook = param1.isLook;
         _loc2_ = WordMapUtil.getSeaPortItem(param1.id);
         title = _loc2_.@portName;
         var _loc3_:Array = _loc2_.@childPort.split(",");
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = int(_loc3_[_loc5_]);
            if(MainData.getInstance().userData.group_id == int(XmlManager.seaPortConf[_loc6_].@type))
            {
               _loc4_ = _loc5_;
            }
            _loc7_ = new PortInfoItem();
            this.listPane.addChild(_loc7_);
            _loc7_.buttonMode = true;
            _loc7_.setData(_loc3_[_loc5_]);
            _loc7_.x = _loc5_ * 91;
            _loc7_.addEventListener(MouseEvent.ROLL_OVER,this.overEvent);
            _loc7_.addEventListener(MouseEvent.ROLL_OUT,this.outEvent);
            _loc7_.addEventListener(MouseEvent.CLICK,this.mouseClick);
            _loc5_++;
         }
         this.selectChange(_loc4_);
         this.checkMoveInshow();
      }
      
      private function checkShow() : void
      {
      }
      
      private function selectChange(param1:int) : void
      {
         var _loc2_:PortInfoItem = this.listPane.getChildAt(param1) as PortInfoItem;
         _loc2_.handler_selected(this.selectedBmp);
         this.refresh(int(_loc2_.getdata()));
         var _loc3_:Array = [this.bg1,this.bg2,this.bg3];
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc3_[_loc4_].visible = false;
            _loc4_++;
         }
         _loc3_[param1].visible = true;
         this.checkMoveInshow();
      }
      
      private function refresh(param1:int) : void
      {
         this.selectPortid = param1;
         var _loc2_:XML = WordMapUtil.getTownForPort(param1);
         this.lblLevel.contentText = _loc2_.@moveLevel;
         var _loc3_:Array = _loc2_.@conditionDesc.split("|");
         if(_loc3_.length > 1)
         {
            _loc3_.shift();
         }
         this.lblCondition.contentText = _loc3_[0];
         this.lblshili.contentText = WordMapUtil.typeToCampName(WordMapUtil.getSeaPortItem(param1).@type);
         this.lblCondition.txtContent.x = 81;
      }
      
      private function mouseClick(param1:Event) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc3_:int = this.listPane.getChildIndex(_loc2_);
         this.selectChange(_loc3_);
      }
      
      private function overEvent(param1:Event) : void
      {
         ItemRender(param1.currentTarget).handler_focusIn(this.selectFocus);
      }
      
      private function outEvent(param1:Event) : void
      {
         ItemRender(param1.currentTarget).handler_focusOut();
      }
   }
}

