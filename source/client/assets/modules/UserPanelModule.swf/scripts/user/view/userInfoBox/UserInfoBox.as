package user.view.userInfoBox
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.user.RolesManager;
   import game.data.user.UserData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.elves.manager.ElvesManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import user.mediator.UserInfoMediator;
   import util.ChineseString;
   import util.Globalization;
   
   public class UserInfoBox extends UISprite implements IModulePart
   {
      
      public var headerImg:Bitmap;
      
      public var vip_mc:Sprite;
      
      public var vip_txt:Label;
      
      public var userBoxMC:UserInfoBoxMC;
      
      public var progress:UserProgressBar;
      
      public var elvesBtn:Button;
      
      private var effectList:Array = [];
      
      private var count:int = 0;
      
      private var timer:Timer;
      
      private var i:int = 0;
      
      private var mc_change:UISkin;
      
      public function UserInfoBox()
      {
         super();
         this.userBoxMC = new UserInfoBoxMC();
         addChild(this.userBoxMC);
         this.headerImg = new Bitmap();
         addChild(this.headerImg);
         this.userBoxMC.head_pos.setToolTip(Globalization.getString("user.6"));
         this.userBoxMC.head_pos.addChild(new Bitmap(new BitmapData(48,48)));
         this.userBoxMC.head_pos.alpha = 0;
         this.progress = new UserProgressBar();
         this.userBoxMC.user_bg_pos.addChild(this.progress);
         this.vip_mc = new Sprite();
         this.vip_mc.addChild(UIManager.getUISkin("VIP"));
         this.vip_txt = new Label("",TextFormatLib.format_0xFFFCB3_9px,[FilterLib.glow_0xFFBA00_5px]);
         this.vip_txt.height = 11;
         this.vip_txt.x = 29;
         this.vip_txt.y = 2;
         this.vip_mc.addChild(this.vip_txt);
         this.vip_mc.x = 2;
         this.vip_mc.y = 7;
         addChild(this.vip_mc);
         this.userBoxMC.btn_openSound.addEventListener(MouseEvent.CLICK,this.closeSoundHandler);
         this.userBoxMC.btn_closeSound.addEventListener(MouseEvent.CLICK,this.openSoundHandler);
         this.userBoxMC.btn_closeSound.setToolTip(Globalization.getString("user.42"));
         this.userBoxMC.btn_openSound.setToolTip(Globalization.getString("user.43"));
         this.elvesBtn = new Button("",TextFormatLib.format_0xFFED89_12px,60,UIManager.getMultiUISkin("elvesBtn"));
         this.elvesBtn.x = 246;
         this.elvesBtn.y = 102;
         this.elvesBtn.setTextOffset(0,18);
         this.elvesBtn.setToolTip(Globalization.getString("elves.11"));
         addChild(this.elvesBtn);
         this.initMediator();
      }
      
      private function closeSoundHandler(param1:MouseEvent) : void
      {
         this.closeSound();
      }
      
      public function closeSound(param1:Boolean = true) : void
      {
         this.userBoxMC.btn_closeSound.visible = true;
         this.userBoxMC.btn_openSound.visible = false;
         param1 && this.setSoundMute(false);
         AppFacade.instance.sendNotification(NoticeConst.OFF_VOLUME);
      }
      
      private function openSoundHandler(param1:MouseEvent) : void
      {
         this.userBoxMC.btn_closeSound.visible = false;
         this.userBoxMC.btn_openSound.visible = true;
         this.setSoundMute(true);
         AppFacade.instance.sendNotification(NoticeConst.ON_VOLUME);
      }
      
      private function setSoundMute(param1:Boolean) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUND_MUTE,new SocketCallback(NetConst.RE_SOUND_MUTE),param1 ? 0 : 1);
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new UserInfoMediator(this));
      }
      
      public function freshUserInfos(param1:UserData, param2:int, param3:int) : void
      {
         var icon:String = null;
         var data:UserData = param1;
         var level:int = param2;
         var zhanli:int = param3;
         switch(data.utid)
         {
            case 1:
               this.headerImg.x = 37;
               this.headerImg.y = 13;
               break;
            case 2:
               this.headerImg.x = 22;
               this.headerImg.y = 20;
               break;
            case 3:
               this.headerImg.x = 38;
               this.headerImg.y = 15;
               break;
            case 4:
               this.headerImg.x = 35;
               this.headerImg.y = 16;
               break;
            case 5:
               this.headerImg.x = 38;
               this.headerImg.y = 18;
               break;
            case 6:
               this.headerImg.x = 39;
               this.headerImg.y = 17;
         }
         icon = RolesManager.instance.getIconByID(data.utid);
         if(!Core.dataLib.chkData(UrlManager.getUserHeadUrl(icon)))
         {
            Core.dataLib.load([UrlManager.getUserHeadUrl(icon)],function loadedHandler():void
            {
               headerImg.bitmapData = Core.dataLib.getImgData(UrlManager.getUserHeadUrl(icon));
            });
         }
         else
         {
            this.headerImg.bitmapData = Core.dataLib.getImgData(UrlManager.getUserHeadUrl(icon));
         }
         this.userBoxMC.txt_lv.setText(level.toString());
         this.userBoxMC.txt_belly.text = this.getValue(data.belly_num);
         this.userBoxMC.txt_belly.setToolTip(Globalization.getString("user.33") + data.belly_num);
         this.userBoxMC.txt_gold.text = this.getValue(data.gold_num);
         this.userBoxMC.txt_gold.setToolTip(Globalization.getString("user.34") + data.gold_num);
         this.userBoxMC.txt_experence.text = this.getValue(data.experience_num);
         this.userBoxMC.txt_experence.setToolTip(Globalization.getString("user.31") + data.experience_num);
         this.userBoxMC.txt_pretige.text = this.getValue(data.prestige_num);
         this.userBoxMC.txt_pretige.setToolTip(Globalization.getString("user.32") + data.prestige_num);
         this.userBoxMC.txt_name.text = data.uname;
         this.changeNum(zhanli.toString(),false);
         this.updateExecution(data.cur_execution,Environment.MAX_EXECUTION);
         this.updateBlood(data.blood_package,data.max_blood_package);
         this.updateVIP(data.vip);
         this.setGroup(data.group_id);
      }
      
      private function changeNum(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc5_:String = null;
         var _loc6_:UISkin = null;
         var _loc7_:MovieClip = null;
         var _loc8_:MovieClip = null;
         this.effectList = [];
         while(this.userBoxMC.mc_zhandouli.numChildren)
         {
            _loc4_ = this.userBoxMC.mc_zhandouli.removeChildAt(0);
         }
         if(param1 == "0")
         {
            return;
         }
         if(!stage)
         {
            param2 = false;
         }
         param2 && this.stage.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         param2 && addEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc5_ = param1.charAt(_loc3_);
            _loc6_ = UIManager.getUISkin("num_" + _loc5_);
            _loc7_ = AssetManager.getMc("BattleValue");
            if(param2)
            {
               _loc8_ = AssetManager.getMc("MC_BattleValue");
               _loc8_.x = 15 + _loc3_ * 13;
               _loc8_.y = 4;
               _loc8_.gotoAndPlay(Math.random() * _loc8_.totalFrames >> 0);
               this.userBoxMC.mc_zhandouli.addChild(_loc8_);
            }
            _loc7_.x = 8 + _loc3_ * 13;
            _loc7_.y = -4;
            _loc7_.visible = !param2;
            _loc7_.num.addChild(_loc6_);
            this.userBoxMC.mc_zhandouli.addChild(_loc7_);
            this.effectList.push([_loc8_,_loc7_]);
            _loc3_++;
         }
      }
      
      private function removedHandler(param1:Event) : void
      {
         var _loc2_:Array = null;
         this.stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
         while(this.effectList.length > 0)
         {
            _loc2_ = this.effectList.shift();
            _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
            _loc2_[1].visible = true;
            _loc2_[1].play();
         }
         this.count = 0;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Array = null;
         this.count += 1;
         if(this.count >= 5)
         {
            _loc2_ = this.effectList.shift();
            _loc2_[0].parent.removeChild(_loc2_[0]);
            _loc2_[1].visible = true;
            _loc2_[1].play();
            if(this.effectList.length == 0)
            {
               this.stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
               removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
            }
            this.count = 0;
         }
      }
      
      public function getValue(param1:Number) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      public function setGroup(param1:int) : void
      {
         switch(param1)
         {
            case Environment.GROUP_WEST:
               this.userBoxMC.group_south.visible = false;
               this.userBoxMC.group_north.visible = false;
               this.userBoxMC.group_west.visible = true;
               break;
            case Environment.GROUP_SOUTH:
               this.userBoxMC.group_west.visible = false;
               this.userBoxMC.group_north.visible = false;
               this.userBoxMC.group_south.visible = true;
               break;
            case Environment.GROUP_NORTH:
               this.userBoxMC.group_west.visible = false;
               this.userBoxMC.group_south.visible = false;
               this.userBoxMC.group_north.visible = true;
         }
      }
      
      public function resetToken(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean) : void
      {
         while(this.userBoxMC.tokenBox.numChildren)
         {
            this.userBoxMC.tokenBox.removeChildAt(0);
         }
         param1 && this.userBoxMC.tokenBox.addChild(this.userBoxMC.token_conquer);
         param2 && this.userBoxMC.tokenBox.addChild(this.userBoxMC.token_copyBattle);
         param3 && this.userBoxMC.tokenBox.addChild(this.userBoxMC.token_source);
         param4 && this.userBoxMC.tokenBox.addChild(this.userBoxMC.token_portBattle);
      }
      
      private function showToolTip(param1:MouseEvent) : void
      {
      }
      
      private function hideToolTip(param1:MouseEvent) : void
      {
      }
      
      public function updateExecution(param1:Number, param2:Number) : void
      {
         this.userBoxMC.txt_move.text = param1 + "/" + param2;
      }
      
      public function updateBlood(param1:Number, param2:Number) : void
      {
         this.progress.updateBloodProgress(param1,param2,true);
      }
      
      public function updateLevel(param1:int) : void
      {
         this.userBoxMC.txt_lv.setText(param1.toString());
      }
      
      public function updateVIP(param1:int) : void
      {
         this.vip_txt.text = param1.toString();
         if(param1 > 0)
         {
            this.vip_mc.visible = true;
         }
         else
         {
            this.vip_mc.visible = false;
         }
      }
      
      public function updateZhanli(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         this.completeHandler(null);
         this.changeNum(param1.toString(),param3);
         this.mc_change && this.mc_change.parent && this.mc_change.parent.removeChild(this.mc_change);
         this.startTimer(param2,param1.toString().length);
      }
      
      private function startTimer(param1:Boolean, param2:int) : void
      {
         this.mc_change = param1 ? UIManager.getUISkin("arrow_green_2") : UIManager.getUISkin("arrow_red_2");
         this.mc_change.x = 175 + param2 * 12;
         this.mc_change.y = param1 ? 5 : 6;
         this.userBoxMC.addChild(this.mc_change);
         this.timer = new Timer(1000,1);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.completeHandler);
         this.timer.start();
      }
      
      private function completeHandler(param1:TimerEvent) : void
      {
         this.timer && this.timer.stop();
         this.mc_change && this.mc_change.parent && this.mc_change.parent.removeChild(this.mc_change);
         this.timer && this.timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.completeHandler);
         this.timer = null;
      }
      
      private function addBuff() : void
      {
      }
      
      public function show(param1:Object) : void
      {
         this.userBoxMC.zdl_toolTip.tooltipClass = CombatValueTip;
         this.userBoxMC.zdl_toolTip.showString = "";
      }
      
      public function setElvesState(param1:Boolean) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         if(param1)
         {
            this.elvesBtn.text = Globalization.getString("elves.10");
         }
         else
         {
            _loc2_ = Number(ElvesManager.getInstance().getMinTime());
            _loc3_ = Math.floor(_loc2_ / (60 * 60 * 24 * 1000));
            if(_loc3_ >= 1)
            {
               this.elvesBtn.text = StringUtil.substitute(Globalization.getString("elves.13"),_loc3_);
            }
            else
            {
               this.elvesBtn.text = Globalization.getString("elves.12");
            }
         }
      }
      
      public function close() : void
      {
      }
   }
}

