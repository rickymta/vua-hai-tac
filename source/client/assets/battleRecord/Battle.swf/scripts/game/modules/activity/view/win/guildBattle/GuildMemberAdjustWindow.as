package game.modules.activity.view.win.guildBattle
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.activity.utils.ActivityUtils;
   import game.modules.activity.view.mc.guildBattle.MemberListUI;
   import game.modules.activity.view.mc.guildBattle.PlayerListUI;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class GuildMemberAdjustWindow extends PopUpWindow
   {
      
      public static const WIDTH:int = 752;
      
      public static const HEIGHT:int = 450;
      
      public static const NAME:String = "game.modules.activity.view.GuildMemberAdjustWindow";
      
      private var _playerListUI:PlayerListUI;
      
      private var _playerDataArr:Array;
      
      private var _memberListUI:MemberListUI;
      
      private var _memberListArr:Array;
      
      private var _saveBtn:Button;
      
      private var _playerNumLabel:Label;
      
      public function GuildMemberAdjustWindow()
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("guildWarAdjustTitle").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("title_bg");
         _loc1_.setSize(88,25);
         _loc1_.x = 190;
         pane.addChild(_loc1_);
         var _loc2_:Label = createLabel(Globalization.getString("guildChallenge.35"),190,2,88,this,"center",TextFormatLib.format_0xffb932_12px_center);
         pane.addChild(_loc2_);
         this._playerListUI = new PlayerListUI(1);
         this._playerListUI.x = 3;
         this._playerListUI.y = 25;
         pane.addChild(this._playerListUI);
         this._playerListUI.endPlayerFun = this.endPlayerHandler;
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.x = 6;
         _loc3_.y = this._playerListUI.height + this._playerListUI.y + 6;
         _loc3_.setSize(470,52);
         pane.addChild(_loc3_);
         var _loc4_:Label = createLabel(Globalization.getString("guildChallenge.17"),6,_loc3_.y + 8,470,this,"center",TextFormatLib.format_0xFFED89_12px_center);
         pane.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("title_bg");
         _loc5_.setSize(88,25);
         _loc5_.x = 562;
         pane.addChild(_loc5_);
         var _loc6_:Label = createLabel(Globalization.getString("guildChallenge.48"),562,2,88,this,"center",TextFormatLib.format_0xffb932_12px_center);
         pane.addChild(_loc6_);
         this._memberListUI = new MemberListUI();
         this._memberListUI.x = this._playerListUI.width + 3;
         this._memberListUI.y = 25;
         pane.addChild(this._memberListUI);
         this._memberListUI.startPlayerFun = this.startPlayerHandler;
         this._saveBtn = new Button(Globalization.getString("guildChallenge.22"),null,75,UIManager.getMultiUISkin("button_big"));
         this._saveBtn.x = this._playerListUI.width + 80;
         this._saveBtn.y = this._playerListUI.height + this._playerListUI.y + 8;
         pane.addChild(this._saveBtn);
         this._saveBtn.addEventListener(MouseEvent.CLICK,this.saveHandler);
         var _loc7_:Label = new Label(Globalization.getString("guildChallenge.23"),TextFormatLib.format_0xEBCE82_12px_center);
         _loc7_.x = 550;
         _loc7_.y = this._saveBtn.y + this._saveBtn.height;
         pane.addChild(_loc7_);
         this._playerNumLabel = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._playerNumLabel.x = _loc7_.x + _loc7_.width;
         this._playerNumLabel.y = this._saveBtn.y + this._saveBtn.height;
         pane.addChild(this._playerNumLabel);
         this.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILDCHALLENGE_ALL,this._memberListUI.pageBtn.currentPage);
      }
      
      private function endPlayerHandler(param1:int) : void
      {
         var _loc2_:GuildMemberDataVo = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this._playerDataArr)
         {
            if(_loc2_.uid == param1)
            {
               _loc3_ = this._playerDataArr.indexOf(_loc2_);
               this._playerDataArr.splice(_loc3_,1);
               break;
            }
         }
         this.freshPlayerList(this._playerDataArr);
         this._memberListUI.updateMemberStatusByUid(param1,false);
         this._playerNumLabel.text = StringUtil.substitute("{0}/30",this._playerDataArr.length);
      }
      
      private function startPlayerHandler(param1:int) : void
      {
         if(this._playerDataArr.length >= ActivityUtils.PLAYER_MAX)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.24"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this._memberListUI.updateMemberStatusByUid(param1,true);
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILDCHALLENGE_FIGHTFORCE,param1);
      }
      
      private function checkIsPlayer(param1:Array) : void
      {
         var _loc2_:GuildMemberDataVo = null;
         var _loc3_:GuildMemberDataVo = null;
         for each(_loc2_ in param1)
         {
            for each(_loc3_ in this._playerDataArr)
            {
               if(_loc2_.uid == _loc3_.uid)
               {
                  _loc2_.isPlayer = true;
                  break;
               }
            }
         }
      }
      
      private function saveHandler(param1:MouseEvent) : void
      {
         this.onExitBtnClick(null);
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         var newPlayerIds:Array = null;
         var newPlayer:GuildMemberDataVo = null;
         var isChange:Boolean = false;
         var okFunc:Function = null;
         var noFunc:Function = null;
         var originalPlayer:GuildMemberDataVo = null;
         var tipsText:String = null;
         var e:Event = param1;
         okFunc = function():void
         {
            var _loc1_:ServiceWarUpdateFightInfoProxy = AppFacade.instance.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
            var _loc2_:int = int(_loc1_.guildWarDistanceFromStartTime()[1]);
            var _loc3_:Array = _loc1_.guildWarCurTimeCanUpdateFightInfo(_loc2_);
            if(_loc3_[0] != 1)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("guildChallenge.47"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_GUILDCHALLENGE_ADJUSTPLAYER,newPlayerIds);
            close();
         };
         noFunc = function():void
         {
            close();
         };
         var proxy:ActivityGuildProxy = AppFacade.instance.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
         newPlayerIds = [];
         for each(newPlayer in this._playerDataArr)
         {
            newPlayerIds.push(newPlayer.uid);
         }
         isChange = false;
         if(newPlayerIds.length != proxy.playersArr.length)
         {
            isChange = true;
         }
         else
         {
            for each(originalPlayer in proxy.playersArr)
            {
               if(newPlayerIds.indexOf(originalPlayer.uid) == -1)
               {
                  isChange = true;
                  break;
               }
            }
         }
         if(isChange)
         {
            tipsText = Globalization.getString("guildChallenge.26");
            if(this._playerDataArr.length < ActivityUtils.PLAYER_MAX)
            {
               tipsText = Globalization.getString("guildChallenge.25");
            }
            if(e == null)
            {
               PopUpCenter.confirmWin(tipsText,okFunc,null,0,true);
            }
            else
            {
               PopUpCenter.confirmWin(tipsText,okFunc,noFunc,0,true);
            }
         }
         else
         {
            this.close();
         }
      }
      
      public function freshPlayerList(param1:Array) : void
      {
         this._playerDataArr = param1.slice();
         this._playerListUI.pageBtn.totalPage = Math.ceil(this._playerDataArr.length / ActivityUtils.LIST_NUM);
         this._playerListUI.updateListData(param1);
         this._playerNumLabel.text = StringUtil.substitute("{0}/30",param1.length);
      }
      
      public function freshMemberList(param1:Array, param2:int) : void
      {
         this._memberListArr = param1.slice();
         this.checkIsPlayer(param1);
         this._memberListUI.pageBtn.totalPage = Math.ceil(param2 / ActivityUtils.LIST_NUM);
         this._memberListUI.updateListData(param1);
      }
      
      public function addPlayer(param1:GuildMemberDataVo) : void
      {
         this._playerDataArr.push(param1);
         this._playerDataArr.sortOn("fightNumber",Array.NUMERIC);
         this._playerListUI.pageBtn.totalPage = Math.ceil(this._playerDataArr.length / ActivityUtils.LIST_NUM);
         this._playerListUI.updateListData(this._playerDataArr);
         this._playerNumLabel.text = StringUtil.substitute("{0}/30",this._playerDataArr.length);
      }
   }
}

