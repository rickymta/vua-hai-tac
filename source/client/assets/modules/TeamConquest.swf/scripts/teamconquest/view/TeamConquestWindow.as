package teamconquest.view
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.ParaEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.movieclip.LoopTimeMovieClip;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.event.WindowEvent;
   import teamconquest.compent.RankListItem;
   import teamconquest.compent.UserListItem;
   import teamconquest.mediator.TeamConquestMediator;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class TeamConquestWindow extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var leftArea:Sprite;
      
      public var centerUpArea:Sprite;
      
      public var rightUpArea:Sprite;
      
      public var centerDownArea:Sprite;
      
      public var btnsArea:Sprite;
      
      public var bgArea:Sprite;
      
      public var humanArea:Sprite;
      
      public var userList:List;
      
      public var rankList:List;
      
      public var rankPageNav:PageNavigatorEnhance;
      
      public var teamConquestTitle:Label;
      
      public var msgListSc:ScrollPane;
      
      public const msgListTextCoor:Sprite = new Sprite();
      
      public var msgListText:TextField;
      
      public var closeBtn:Button;
      
      public var partnerBtn:ImgButton;
      
      public var stoneBtn:ImgButton;
      
      public var helpBtn:Button;
      
      public var roles:Dictionary;
      
      public var armies:Dictionary;
      
      public var allRoles:Dictionary;
      
      private var rolesPosition:Array = [new Point(400,365),new Point(470,335),new Point(340,415)];
      
      private var rolesPositionArmy:Array = [new Point(780,330),new Point(845,375),new Point(920,420)];
      
      public var onClose:Function;
      
      private var bg:UISkin;
      
      private var effect:LoopTimeMovieClip;
      
      private var armisArr:Array;
      
      private const tweenArray:Array = [];
      
      private var tweenIndexKey:int;
      
      public var timerCount:Label;
      
      private var rightMidArea:Sprite;
      
      public var teamName:Label;
      
      public var btnReresh:Button;
      
      public var strengthenBtn:ImgButton;
      
      public var astrolabeBtn:ImgButton;
      
      public var petBtn:ImgButton;
      
      public var btnMateOpponent:Button;
      
      public var btnUpdateFightInfo:Button;
      
      public var btnChangePartner:Button;
      
      public var reMateCountLabel:Label;
      
      public var viewOpponentLabel:Label;
      
      public var btnAddMateCount:Button;
      
      public var btnAddViewCount:Button;
      
      public var btnViewOpponent:Button;
      
      public var btnPk:Button;
      
      public var btnReMate:Button;
      
      public var score:Label;
      
      public var place:Label;
      
      public var pkCount:Label;
      
      public var btnViewReward:Button;
      
      private var teamConquestTitleParent:Sprite;
      
      private var btnsArea2:Sprite;
      
      public var activeTimeLabel:Label;
      
      private var rightLeaderIcon:UISkin;
      
      private var leftLeaderIcon:UISkin;
      
      public function TeamConquestWindow()
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:DisplayObject = null;
         var _loc3_:DisplayObject = null;
         super();
         this.isLive = false;
         this.roles = new Dictionary();
         this.armies = new Dictionary();
         this.allRoles = new Dictionary();
         addChild(_loc1_ = UIManager.getUISkin("TeamConquestBg"));
         addChild(this.bgArea = new Sprite());
         addChild(this.humanArea = new Sprite());
         addChild(this.leftArea = new Sprite());
         addChild(this.centerUpArea = new Sprite());
         addChild(this.rightUpArea = new Sprite());
         addChild(this.rightMidArea = new Sprite());
         addChild(this.centerDownArea = new Sprite());
         addChild(this.btnsArea = new Sprite());
         addChild(this.btnsArea2 = new Sprite());
         this.leftArea.addChild(this.userList = new List(220,100,new ClassFactory(UserListItem),2));
         this.userList.canFouces = this.userList.canSelected = false;
         this.userList.x = 8;
         this.userList.y = 25;
         this.leftArea.addChild(this.timerCount = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.timerCount.x = 10;
         this.timerCount.y = 120;
         this.centerUpArea.addChild(_loc1_ = UIManager.getUISkin("TeamConquestIcon1"));
         _loc1_.x = 0;
         _loc1_.y = 5;
         this.centerUpArea.addChild(this.teamConquestTitleParent = new Sprite());
         this.teamConquestTitleParent.x = 50;
         this.teamConquestTitleParent.y = 10;
         this.centerUpArea.addChild(this.activeTimeLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.activeTimeLabel.x = -35;
         this.activeTimeLabel.y = 70;
         this.rightUpArea.addChild(_loc1_ = UIManager.getUISkin("black_bg4"));
         (_loc1_ as UISkin).setSize(340,85);
         this.rightUpArea.addChild(this.msgListSc = new ScrollPane(340,85));
         this.msgListText = new TextField();
         this.msgListText.selectable = false;
         this.msgListSc.addToPane(this.msgListTextCoor);
         this.msgListText.width = 333;
         this.msgListText.wordWrap = true;
         this.msgListTextCoor.addChild(this.msgListText);
         this.msgListTextCoor.mouseEnabled = false;
         this.rightMidArea.addChild(_loc1_ = UIManager.getUISkin("black_bg4"));
         (_loc1_ as UISkin).setSize(200,420);
         _loc1_.x = 5;
         _loc1_.y = 0;
         this.rightMidArea.addChild(_loc1_ = new Label(Globalization.getString("TeamConquest.1"),TextFormatLib.format_0xFFB932_12px));
         _loc1_.x = 80;
         _loc1_.y = 5;
         this.rightMidArea.addChild(_loc1_ = UIManager.getUISkin("line2"));
         (_loc1_ as UISkin).setSize(190,2);
         _loc1_.x = 8;
         _loc1_.y = 27;
         this.rightMidArea.addChild(this.rankList = new List(220,20,new ClassFactory(RankListItem),2));
         this.rankList.x = 8;
         this.rankList.y = 40;
         this.rightMidArea.addChild(_loc1_ = UIManager.getUISkin("line2"));
         (_loc1_ as UISkin).setSize(190,2);
         _loc1_.x = 8;
         _loc1_.y = 260;
         this.rightMidArea.addChild(this.rankPageNav = new PageNavigatorEnhance());
         this.rankPageNav.x = 50;
         this.rankPageNav.y = 270;
         this.rightMidArea.addChild(this.teamName = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.teamName.x = 30;
         this.teamName.y = 305;
         this.rightMidArea.addChild(this.place = new Label(Globalization.getString(""),TextFormatLib.format_0xFFB932_12px));
         this.place.x = 40;
         this.place.y = 325;
         this.rightMidArea.addChild(this.score = new Label(Globalization.getString(""),TextFormatLib.format_0xFFB932_12px));
         this.score.x = 110;
         this.score.y = 325;
         this.rightMidArea.addChild(this.pkCount = new Label(Globalization.getString(""),TextFormatLib.format_0xFFB932_12px));
         this.pkCount.x = 40;
         this.pkCount.y = 355;
         this.rightMidArea.addChild(this.btnReresh = new Button(Globalization.getString("TeamConquest.8"),null,80,UIManager.getMultiUISkin("button_big")));
         this.btnReresh.x = 20;
         this.btnReresh.y = 385;
         this.rightMidArea.addChild(this.btnViewReward = new Button(Globalization.getString("TeamConquest.9"),null,80,UIManager.getMultiUISkin("button_big")));
         this.btnViewReward.x = 110;
         this.btnViewReward.y = 385;
         this.centerDownArea.addChild(_loc1_ = UIManager.getUISkin("text_bg_17"));
         _loc1_.x = -20;
         _loc1_.y = 180;
         (_loc1_ as UISkin).setSize(500,120);
         this.centerDownArea.addChild(this.btnPk = new Button("",null,80,UIManager.getMultiUISkin("TeamConquestPkBtn")));
         this.btnPk.x = 145;
         this.btnPk.y = 25;
         this.btnPk.visible = false;
         this.centerDownArea.addChild(this.btnMateOpponent = new Button("",null,80,UIManager.getMultiUISkin("TeamConquestMatchingBtn")));
         this.btnMateOpponent.x = 140;
         this.btnMateOpponent.y = 60;
         this.btnMateOpponent.visible = false;
         this.centerDownArea.addChild(this.btnViewOpponent = new Button("",null,80,UIManager.getMultiUISkin("TeamConquestViewInfoBtn")));
         this.btnViewOpponent.x = 80;
         this.btnViewOpponent.y = 115;
         this.btnViewOpponent.visible = false;
         this.centerDownArea.addChild(this.btnReMate = new Button("",null,80,UIManager.getMultiUISkin("TeamReMatchingBtn")));
         this.btnReMate.x = 250;
         this.btnReMate.y = this.btnViewOpponent.y;
         this.btnReMate.visible = false;
         this.centerDownArea.addChild(this.btnUpdateFightInfo = new Button("",null,120,UIManager.getMultiUISkin("TeamConquestUpdateBtn")));
         this.btnUpdateFightInfo.x = 80;
         this.btnUpdateFightInfo.y = 190;
         this.centerDownArea.addChild(this.btnChangePartner = new Button("",null,80,UIManager.getMultiUISkin("TeamConquestIcon6")));
         this.btnChangePartner.x = 220;
         this.btnChangePartner.y = this.btnUpdateFightInfo.y;
         this.btnViewOpponent.visible = this.btnReMate.visible = this.btnPk.visible = false;
         this.centerDownArea.addChild(this.viewOpponentLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.viewOpponentLabel.x = 100;
         this.viewOpponentLabel.y = 230;
         this.centerDownArea.addChild(this.reMateCountLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.reMateCountLabel.x = this.viewOpponentLabel.x;
         this.reMateCountLabel.y = this.viewOpponentLabel.y + 30;
         this.centerDownArea.addChild(this.btnAddViewCount = new Button(Globalization.getString("TeamConquest.12"),null,80,UIManager.getMultiUISkin("btn_topMenu")));
         this.btnAddViewCount.x = 250;
         this.btnAddViewCount.y = this.viewOpponentLabel.y;
         this.centerDownArea.addChild(this.btnAddMateCount = new Button(Globalization.getString("TeamConquest.12"),null,80,UIManager.getMultiUISkin("btn_topMenu")));
         this.btnAddMateCount.x = this.btnAddViewCount.x;
         this.btnAddMateCount.y = this.reMateCountLabel.y;
         this.centerDownArea.visible = false;
         this.btnsArea2.addChild(this.closeBtn = new Button("",null,80,UIManager.getMultiUISkin("btn_return")));
         this.btnsArea2.addChild(this.helpBtn = new Button("",null,80,UIManager.getMultiUISkin("soul_Help_button"))) as Button;
         this.btnsArea.addChild(this.partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner")));
         this.partnerBtn.setToolTip(Globalization.getString("button.2"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.petBtn = new ImgButton(UIManager.getMultiUISkin("petModuleMenu")));
         this.petBtn.setToolTip(Globalization.getString("user.11"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.stoneBtn = new ImgButton(UIManager.getMultiUISkin("mainGem")));
         this.stoneBtn.setToolTip(Globalization.getString("button.11"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.strengthenBtn = new ImgButton(UIManager.getMultiUISkin("strengthen")));
         this.strengthenBtn.setToolTip(Globalization.getString("button.5"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.astrolabeBtn = new ImgButton(UIManager.getMultiUISkin("astrolabe")));
         this.astrolabeBtn.setToolTip(Globalization.getString("button.12"),UISprite.RIGHT_MIDDLE);
         this.astrolabeBtn.x = 0;
         this.strengthenBtn.x = this.astrolabeBtn.x - 60;
         this.stoneBtn.x = this.strengthenBtn.x - 60;
         this.petBtn.x = this.stoneBtn.x - 60;
         this.partnerBtn.x = this.petBtn.x - 60;
         this.helpBtn.x = 0;
         this.closeBtn.x = this.helpBtn.x - 60;
         this.stoneBtn.y = this.partnerBtn.y = 10;
         this.stoneBtn.y -= 7;
         this.stageResize();
         AppFacade.instance.registerMediator(new TeamConquestMediator(TeamConquestMediator.NAME,this));
      }
      
      public function initRoles(param1:Array, param2:int) : void
      {
         var cur:Object = null;
         var info:PlayerInfo = null;
         var tempArr:Array = null;
         var i:int = 0;
         var p:Point = null;
         var role:Object = null;
         var users:Array = param1;
         var leader:int = param2;
         var ClassReference:Class = getDefinitionByName("train.map.player.HeroRole") as Class;
         for each(cur in this.roles)
         {
            info = cur.info;
            cur.dispose();
            cur.parent && cur.parent.removeChild(cur);
            delete this.roles[info.uid];
            delete this.allRoles[info.uid];
         }
         this.leftLeaderIcon && this.leftLeaderIcon.parent && this.leftLeaderIcon.parent.removeChild(this.leftLeaderIcon);
         this.leftLeaderIcon = null;
         tempArr = [];
         i = 0;
         for each(cur in users)
         {
            info = new PlayerInfo();
            info.uid = cur.uid;
            info.uniqueId = info.uid.toString();
            info.type = PlayerType.human;
            info.name = cur.uname;
            info.typeid = XmlManager.roleConf.role.(@htid == cur.htid)[0].@imgID;
            info.roleTemplateID = cur.htid;
            p = this.rolesPosition[i++];
            role = new ClassReference();
            role.info = info;
            role.head.setTxtColor(16772489);
            role.initRole(info.typeid,info.roleTemplateID,info.dress);
            role.x = p.x;
            role.y = p.y;
            this.humanArea.addChild(role as DisplayObject);
            this.roles[info.uid] = role;
            this.allRoles[info.uid] = role;
            tempArr.push(role);
            if(leader == cur.uid)
            {
               this.humanArea.addChild(this.leftLeaderIcon = UIManager.getUISkin("TeamConquestIcon7"));
               this.leftLeaderIcon.x = role.x;
               this.leftLeaderIcon.y = role.y - role.height - 30;
            }
         }
         if(tempArr.length == 3)
         {
            this.humanArea.addChild(tempArr[1]);
            this.humanArea.addChild(tempArr[0]);
            this.humanArea.addChild(tempArr[2]);
         }
      }
      
      public function setTitleTimes(param1:int) : void
      {
         var _loc5_:UISkin = null;
         while(this.teamConquestTitleParent.numChildren != 0)
         {
            (this.teamConquestTitleParent.removeChildAt(0) as UISkin).dispose();
         }
         var _loc2_:String = param1.toString();
         var _loc3_:int = _loc2_.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = UIManager.getUISkin("war" + _loc2_.charAt(_loc4_));
            _loc5_.x = _loc4_ * 26 + (_loc3_ == 1 ? 14 : 0);
            this.teamConquestTitleParent.addChild(_loc5_);
            _loc4_++;
         }
         this.teamConquestTitleParent.x = 40;
      }
      
      public function stageResize() : void
      {
         this.bgArea.x = this.bgArea.y = 0;
         this.humanArea.x = this.humanArea.y = 0;
         this.leftArea.x = 0;
         this.leftArea.y = 150;
         this.centerUpArea.x = 475;
         this.centerDownArea.x = (Core.stgW >> 1) - 200;
         this.centerDownArea.y = Core.stgH - 300;
         this.rightUpArea.x = Core.stgW - 338;
         this.rightUpArea.y = 0;
         this.rightMidArea.x = Core.stgW - 200;
         this.rightMidArea.y = this.rightUpArea.y + 100;
         this.btnsArea.x = Core.stgW - 100;
         this.btnsArea.y = Core.stgH - 80;
         this.btnsArea2.x = 150;
         this.btnsArea2.y = 350;
      }
      
      public function showBg(param1:int) : void
      {
         if(this.bg)
         {
            this.bg.dispose();
            this.bg.parent && this.bg.parent.removeChild(this.bg);
         }
         this.bgArea.addChild(this.bg = UIManager.getUISkin("BloodWarBg" + param1));
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         this.dispatchEvent(new Event(WindowEvent.Window_Close));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamConquestMediator.NAME);
         this.onClose && this.onClose();
         super.dispose();
      }
      
      public function showArmies(param1:Array, param2:int) : void
      {
         var i:int;
         var cur:Object = null;
         var info:PlayerInfo = null;
         var p:Point = null;
         var role:Object = null;
         var opponents:Array = param1;
         var leader:int = param2;
         var ClassReference:Class = getDefinitionByName("train.map.player.HeroRole") as Class;
         for each(cur in this.armies)
         {
            info = cur.info;
            cur.dispose();
            cur.parent && cur.parent.removeChild(cur);
            delete this.armies[info.uniqueId];
            delete this.allRoles[info.uniqueId];
         }
         this.armisArr = [];
         this.rightLeaderIcon && this.rightLeaderIcon.parent && this.rightLeaderIcon.parent.removeChild(this.rightLeaderIcon);
         this.rightLeaderIcon = null;
         if(opponents == null || opponents.length == 0)
         {
            return;
         }
         i = 0;
         for each(cur in opponents)
         {
            info = new PlayerInfo();
            info.uid = cur.uid;
            info.uniqueId = info.uid.toString();
            info.type = PlayerType.human;
            info.name = cur.uname;
            info.typeid = XmlManager.roleConf.role.(@htid == cur.htid)[0].@imgID;
            info.roleTemplateID = cur.htid;
            p = this.rolesPositionArmy[i++];
            role = new ClassReference();
            role.info = info;
            role.head.setTxtColor(16772489);
            role.initRole(info.typeid,info.roleTemplateID,info.dress,-1,1);
            role.x = p.x;
            role.y = p.y;
            this.humanArea.addChild(role as DisplayObject);
            this.armies[info.uid] = role;
            this.allRoles[info.uid] = role;
            if(leader == cur.uid)
            {
               this.humanArea.addChild(this.rightLeaderIcon = UIManager.getUISkin("TeamConquestIcon7"));
               this.rightLeaderIcon.x = role.x;
               this.rightLeaderIcon.y = role.y - role.height - 30;
            }
         }
      }
      
      public function showEffect(param1:Object) : void
      {
         var _loc2_:MovieClip = AssetManager.getMc("meffect_2");
         addChild(this.effect = new LoopTimeMovieClip(_loc2_,"BLOODWAR_SELECT_EFFECT2_OVER",1,true,param1));
         var _loc3_:DisplayObject = this.armisArr[param1.index];
         this.effect.x = _loc3_.x + 20;
         this.effect.y = _loc3_.y;
         this.effect.addEventListener("BLOODWAR_SELECT_EFFECT2_OVER",this.onEffectEnd);
      }
      
      protected function onEffectEnd(param1:Event) : void
      {
         this.dispatchEvent(new ParaEvent("BLOODWAR_SELECT_EFFECT2_OVER",(param1.target as LoopTimeMovieClip).para));
      }
      
      protected function onTest(param1:Event) : void
      {
      }
      
      public function showAllocaEffect(param1:Point, param2:int, param3:int) : void
      {
         var _loc4_:Array = [];
         var _loc5_:DisplayObject = _loc4_[param3];
         var _loc6_:Point = _loc5_.localToGlobal(new Point(0,0));
         _loc6_.y -= 10;
         this.generateOneAnimation(0.1,param1,_loc6_);
         this.generateOneAnimation(0.2,param1,_loc6_);
         this.generateOneAnimation(0.3,param1,_loc6_);
         this.generateOneAnimation(0.4,param1,_loc6_);
         this.generateOneAnimation(0.5,param1,_loc6_);
      }
      
      public function showTakeEffect(param1:Point) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:* = undefined;
         var _loc4_:Point = null;
         for each(_loc3_ in this.roles)
         {
            if(_loc3_.info.uid == MainData.getInstance().userData.uid)
            {
               _loc2_ = _loc3_;
               break;
            }
         }
         _loc4_ = _loc2_.localToGlobal(new Point(0,0));
         _loc4_.y -= 10;
         this.generateOneAnimation(0.1,param1,_loc4_);
         this.generateOneAnimation(0.2,param1,_loc4_);
         this.generateOneAnimation(0.3,param1,_loc4_);
         this.generateOneAnimation(0.4,param1,_loc4_);
         this.generateOneAnimation(0.5,param1,_loc4_);
         this.generateOneAnimation(0.6,param1,_loc4_);
         this.generateOneAnimation(0.7,param1,_loc4_,"BloodTakeEffectOver");
      }
      
      private function generateOneAnimation(param1:Number, param2:Point, param3:Point, param4:String = null) : void
      {
         var lastTime:Number;
         var ui:UISkin;
         var t:uint = 0;
         var baseTime:Number = param1;
         var from:Point = param2;
         var to:Point = param3;
         var eventName:String = param4;
         if(!this.stage)
         {
            if(eventName)
            {
               dispatchEvent(new Event(eventName,true));
            }
            return;
         }
         ++this.tweenIndexKey;
         t = uint(this.tweenIndexKey);
         lastTime = 1;
         lastTime = baseTime + Math.random() * 0.2;
         ui = UIManager.getUISkin("grainYellow");
         ui.x = from.x;
         ui.y = from.y;
         this.stage.addChild(ui);
         this.tweenArray[this.tweenIndexKey] = TweenMax.to(ui,lastTime,{
            "x":to.x,
            "y":to.y,
            "onComplete":function():void
            {
               var _loc1_:* = tweenArray[t];
               if(_loc1_)
               {
                  if(_loc1_.target)
                  {
                     DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                  }
                  _loc1_.kill();
               }
               delete tweenArray[t];
               if(eventName)
               {
                  dispatchEvent(new Event(eventName,true));
               }
            }
         });
      }
   }
}

