package captain.mvc.view
{
   import captain.mvc.data.VassalData;
   import captain.mvc.mc.VassalPaneMC;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.vassal.ITrainVassalProject;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.event.ListEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class VassalsPanel extends UISprite
   {
      
      public static const RESIST_MASTER:String = "resistMaster";
      
      public static const RELEASE_VASSAL:String = "releaseVassal";
      
      public static const SHOW_USERINFO:String = "showUserInfo";
      
      public static const SHOW_GUILDINFO:String = "showGuildInfo";
      
      public static const CHAT:String = "chat";
      
      public static const ADDFRIEND:String = "addFriend";
      
      public static const INVITETOGUILD:String = "inviteToGuild";
      
      public static const ADDSHIELD:String = "addShield";
      
      private var paneMC:VassalPaneMC;
      
      private var _selectedVassalID:int;
      
      private var _masterID:int;
      
      private var vassalList:Array;
      
      private var trainDataList:Vector.<ITrainVassalProject>;
      
      private const NUM_PERPAGE:int = 9;
      
      private var trainSp:UISprite;
      
      private var _trainID:String;
      
      private var _selectedPos:int;
      
      public function VassalsPanel()
      {
         super();
         this.y = 8;
         this.x = -6;
         this.paneMC = new VassalPaneMC();
         addChild(this.paneMC);
         this.paneMC.txt_subordinate_name.text = "";
         this.paneMC.txt_subordinate_position.text = "";
         this.paneMC.txt_subordinate_rewardValue.text = "";
         this.paneMC.txt_subordinate_team.htmlText = "";
         this.paneMC.btn_release.text = Globalization.getString("sail.4");
         this.paneMC.btn_release.setToolTip(Globalization.getString("sail.40"));
         this.paneMC.btn_release.visible = false;
         this.paneMC.btn_resist.text = Globalization.getString("sail.5");
         this.paneMC.btn_resist.visible = false;
         this.paneMC.btn_tuning.setToolTip(Globalization.getString("vassal.11"));
         this.paneMC.vassalList.leftSpace = 5;
         this.paneMC.vassalList.topSpace = 5;
         this.paneMC.vassalList.lineMaxChildrenNumber = 3;
         this.paneMC.vassalList.rowMaxChildrenNumber = 2;
         this.paneMC.vassalList.lineSpace = 2;
         this.paneMC.vassalList.rowSpace = 10;
         this.initVassalList();
         this.trainSp = new UISprite();
         this.paneMC.trainList.addToPane(this.trainSp);
         this.paneMC.btn_release.addEventListener(MouseEvent.CLICK,this.releaseVassal_Handler);
         this.paneMC.txt_subordinate_name.addEventListener(MouseEvent.CLICK,this.showUserMenuHandler);
         this.paneMC.txt_subordinate_team.addEventListener(TextEvent.LINK,this.seeGuildHandler);
         this.paneMC.btn_resist.addEventListener(MouseEvent.CLICK,this.resist_Handler);
         this.paneMC.btn_tuning.addEventListener(MouseEvent.CLICK,this.trainSlot_Handler);
      }
      
      private function seeGuildHandler(param1:TextEvent) : void
      {
         if(param1.text == "")
         {
            return;
         }
         dispatchEvent(new DataEvent(SHOW_GUILDINFO,false,false,param1.text));
      }
      
      private function resist_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(RESIST_MASTER,false,false,this.selectedVassalID.toString()));
      }
      
      private function releaseVassal_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(RELEASE_VASSAL,false,false,this.selectedVassalID.toString()));
      }
      
      private function initVassalList() : void
      {
         var _loc2_:VassalHead = null;
         this.vassalList = [];
         var _loc1_:uint = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = new VassalHead();
            _loc2_.name = "vassal" + _loc1_;
            this.paneMC.vassalList.addChild(_loc2_);
            this.vassalList.push(_loc2_);
            _loc2_.addEventListener(MouseEvent.CLICK,this.selectedVassal_Handler);
            _loc1_++;
         }
      }
      
      private function freshTrainList(param1:Vector.<ITrainVassalProject>) : void
      {
         var _loc4_:TrainSlot = null;
         var _loc5_:UISkin = null;
         var _loc2_:int = int(param1.length);
         this.trainSp.dispose();
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc3_ % 3 == 0)
            {
               _loc5_ = UIManager.getUISkin("text_bg");
               _loc5_.setSize(300,103);
               _loc5_.x = 0;
               _loc5_.y = 113 * int(_loc3_ / 3);
               this.trainSp.addChild(_loc5_);
            }
            _loc4_ = new TrainSlot();
            _loc4_.setData(param1[_loc3_]);
            _loc4_.x = 30 + _loc3_ % 3 * 80;
            _loc4_.y = 5 + 113 * int(_loc3_ / 3);
            this.trainSp.addChild(_loc4_);
            _loc4_.addEventListener(MouseEvent.CLICK,this.clickHandler);
            _loc3_++;
         }
         this.paneMC.trainList.updateUI();
      }
      
      protected function clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this._trainID && (TrainSlot(this.trainSp.getChildByName(this._trainID)).filters = []);
         this._trainID = param1.currentTarget.name;
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this.paneMC.btn_tuning.enabled = true;
      }
      
      private function trainSlot_Handler(param1:MouseEvent) : void
      {
         if(this._trainID == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         dispatchEvent(new DataEvent(TrainSlot.TRAIN_VASSAL,false,false,this._trainID));
      }
      
      private function selectedVassal_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(int(param1.currentTarget.name) == 0)
         {
            return;
         }
         this.resetPane();
         this.vassalList[this._selectedPos].filters = [];
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         this._selectedPos = this.vassalList.indexOf(param1.currentTarget);
         this._selectedVassalID = param1.currentTarget.name;
         this.paneMC.label_name.text = this._selectedPos == 0 ? Globalization.getString("sail.7") : Globalization.getString("sail.8");
         var _loc2_:VassalData = VassalHead(param1.currentTarget).data;
         this.paneMC.txt_subordinate_name.text = _loc2_.uname;
         this.paneMC.txt_subordinate_position.text = _loc2_.port_id == 0 ? Globalization.getString("user.8") : XmlManager.seaPortConf[_loc2_.port_id].@portName;
         this.paneMC.txt_subordinate_rewardValue.text = _loc2_.offer_reward.toString();
         this.paneMC.txt_subordinate_lv.text = _loc2_.offer_reward_level.toString();
         this.paneMC.txt_subordinate_team.htmlText = _loc2_.guild_name == "" ? Globalization.getString("user.8") : StringUtil.substitute("<a href=\'event:{0}\'>{1}</a>",_loc2_.guild_id,_loc2_.guild_name);
         this.paneMC.txt_battle_ph.text = _loc2_.arena_position ? _loc2_.arena_position.toString() : Globalization.getString("user.8");
         var _loc3_:Boolean = Boolean(_loc2_.uid == this._masterID);
         this.paneMC.btn_release.visible = !_loc3_;
         this.paneMC.btn_resist.visible = _loc3_;
         this.paneMC.btn_tuning.enabled = this._trainID != "";
      }
      
      private function showUserMenuHandler(param1:MouseEvent) : void
      {
         if(this.paneMC.txt_subordinate_name.text == "")
         {
            return;
         }
         Menu.createMenu().addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
         var _loc2_:Point = param1.currentTarget.localToGlobal(new Point(param1.localX,param1.localY));
         Menu.show(_loc2_.x,_loc2_.y,this.getMenuData());
      }
      
      private function getMenuData() : Array
      {
         var _loc1_:Array = [{
            "label":Globalization.getString("menu.1"),
            "event":SHOW_USERINFO
         },{
            "label":Globalization.getString("menu.2"),
            "event":CHAT
         }];
         _loc1_.push({
            "label":Globalization.getString("menu.6"),
            "event":ADDFRIEND
         });
         _loc1_.push({
            "label":Globalization.getString("menu.4"),
            "event":ADDSHIELD
         });
         return _loc1_;
      }
      
      protected function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         if(!UserBaseInfoGroup.instance.getUNameByUID(this.selectedVassalID))
         {
            UserBaseInfoGroup.instance.addUserBaseInfo(this.selectedVassalID,this.paneMC.txt_subordinate_name.text);
         }
         dispatchEvent(new DataEvent(param1.data.event,false,false,this.selectedVassalID.toString()));
      }
      
      public function setData(param1:Vector.<VassalData>, param2:Vector.<ITrainVassalProject>, param3:VassalData) : void
      {
         var _loc6_:VassalHead = null;
         var _loc4_:int = param1.length + 1;
         var _loc5_:uint = 1;
         while(_loc5_ < 6)
         {
            _loc6_ = this.vassalList[_loc5_] as VassalHead;
            _loc6_.clearInfo();
            if(_loc5_ >= _loc4_)
            {
               _loc6_.visible = false;
            }
            else
            {
               _loc6_.visible = true;
               _loc6_.name = param1[_loc5_ - 1].uid.toString();
               _loc6_.setData(param1[_loc5_ - 1]);
            }
            _loc5_++;
         }
         this.setMaster(param3);
         this.trainDataList = param2;
         this.freshTrainList(this.trainDataList);
         this.paneMC.btn_tuning.enabled = false;
         this._trainID = "";
      }
      
      private function setMaster(param1:VassalData) : void
      {
         var _loc2_:VassalHead = this.vassalList[0] as VassalHead;
         _loc2_.clearInfo();
         _loc2_.setData(null,true);
         if(!param1 || param1.uid == 0)
         {
            return;
         }
         _loc2_.name = param1.uid.toString();
         _loc2_.setData(param1,true);
         this._masterID = param1.uid;
      }
      
      public function removeVassalByID(param1:int) : void
      {
         if(param1 == this.selectedVassalID)
         {
            this._selectedVassalID = 0;
            this.paneMC.btn_release.visible = false;
            this.resetPane();
         }
         var _loc2_:VassalHead = this.paneMC.vassalList.getChildByName(param1.toString()) as VassalHead;
         _loc2_ && (_loc2_.filters = []);
         _loc2_ && (_loc2_.visible = false);
         _loc2_ && _loc2_.clearInfo();
      }
      
      public function updateMaster(param1:VassalData) : void
      {
         this.setMaster(param1);
      }
      
      public function get selectedVassalID() : int
      {
         return this._selectedVassalID;
      }
      
      public function clearInfo() : void
      {
         var _loc2_:VassalHead = null;
         this._selectedVassalID = 0;
         this.paneMC.btn_release.visible = false;
         var _loc1_:uint = 1;
         while(_loc1_ < 6)
         {
            _loc2_ = this.vassalList[_loc1_] as VassalHead;
            _loc2_.clearInfo();
            _loc1_++;
         }
         this.resetPane();
      }
      
      public function resetPane() : void
      {
         this.paneMC.txt_subordinate_name.text = "";
         this.paneMC.txt_subordinate_position.text = "";
         this.paneMC.txt_subordinate_rewardValue.text = "";
         this.paneMC.txt_subordinate_team.htmlText = "";
         this.paneMC.txt_battle_ph.text = "";
         this.paneMC.txt_subordinate_lv.text = "";
         this.paneMC.btn_release.visible = false;
         this.paneMC.btn_tuning.enabled = false;
         this.paneMC.btn_resist.visible = false;
      }
   }
}

