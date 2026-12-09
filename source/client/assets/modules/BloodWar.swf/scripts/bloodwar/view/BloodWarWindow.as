package bloodwar.view
{
   import bloodwar.compent.UserListItem;
   import bloodwar.mediator.BloodWarMediator;
   import bloodwar.proxy.BloodWarProxy;
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import game.data.MainData;
   import game.manager.AssetManager;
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
   import util.DisplayHelper;
   import util.Globalization;
   
   public class BloodWarWindow extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var leftArea:Sprite;
      
      public var leftUpArea:Sprite;
      
      public var centerUpArea:Sprite;
      
      public var rightUpArea:Sprite;
      
      public var centerDownArea:Sprite;
      
      public var btnsArea:Sprite;
      
      public var nearlyLevelBtn:Button;
      
      public var allServerBtn:Button;
      
      public var bgArea:Sprite;
      
      public var humanArea:Sprite;
      
      public var firstIconParent:Sprite;
      
      public var leftLvTxt:Label;
      
      public var leftLevelTxt:Label;
      
      public var leftStarTxt:Label;
      
      public var userList:List;
      
      public var usersPageNav:PageNavigatorEnhance;
      
      public var currentPlace:Label;
      
      public var leftToSmall:Button;
      
      public var leftToResize:Button;
      
      public var currentResult:Label;
      
      public var bestResult:Label;
      
      public var remainStar:Label;
      
      public var remainCount:Label;
      
      public var msgListSc:ScrollPane;
      
      public const msgListTextCoor:Sprite = new Sprite();
      
      public var msgListText:TextField;
      
      public var currentAttribute:Label;
      
      public var attackAddon:Label;
      
      public var defenceAddon:Label;
      
      public var bloodAddon:Label;
      
      public var energyAddon:Label;
      
      public var closeBtn:Button;
      
      public var partnerBtn:ImgButton;
      
      public var formationBtn:ImgButton;
      
      public var stoneBtn:ImgButton;
      
      public var helpBtn:Button;
      
      public var roles:Dictionary;
      
      public var armies:Dictionary;
      
      public var allRoles:Dictionary;
      
      private var rolesPosition:Array = [new Point(290,530),new Point(360,500),new Point(230,580)];
      
      private var rolesPositionArmy:Array = [new Point(900,500),new Point(970,530),new Point(1030,580)];
      
      public var reChallegeBtn:Button;
      
      public var leftLvBg:UISkin;
      
      public var firstName:Label;
      
      public var addCount:Button;
      
      public var onClose:Function;
      
      private var bg:UISkin;
      
      public var continueArea:Sprite;
      
      public var continueLabel1:Label;
      
      public var continueLabel2:Label;
      
      public var continueLabel3:Label;
      
      private var effect:LoopTimeMovieClip;
      
      private var armisArr:Array;
      
      private const tweenArray:Array = [];
      
      private var tweenIndexKey:int;
      
      public var usersPageFirst:Button;
      
      public var usersPageLast:Button;
      
      public function BloodWarWindow()
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:DisplayObject = null;
         var _loc3_:DisplayObject = null;
         super();
         this.isLive = false;
         this.roles = new Dictionary();
         this.armies = new Dictionary();
         this.allRoles = new Dictionary();
         addChild(this.bgArea = new Sprite());
         addChild(this.humanArea = new Sprite());
         addChild(this.leftArea = new Sprite());
         addChild(this.leftUpArea = new Sprite());
         addChild(this.centerUpArea = new Sprite());
         addChild(this.rightUpArea = new Sprite());
         addChild(this.centerDownArea = new Sprite());
         addChild(this.btnsArea = new Sprite());
         this.leftArea.addChild(_loc1_ = UIManager.getUISkin("BloodWarIcon5"));
         (_loc1_ as UISkin).setSize(236,510);
         _loc1_.x = 0;
         _loc1_.y = 0;
         this.leftArea.addChild(_loc1_ = UIManager.getUISkin("BloodWarIcon1"));
         _loc1_.x = 74;
         _loc1_.y = 30;
         this.leftArea.addChild(_loc1_ = UIManager.getUISkin("BloodWarIcon2"));
         _loc1_.x = 58;
         _loc1_.y = 65;
         this.leftArea.addChild(_loc1_ = UIManager.getUISkin("formation_bg"));
         (_loc1_ as UISkin).setSize(70,70);
         _loc1_.x = 75;
         _loc1_.y = 85;
         this.leftArea.addChild(this.firstIconParent = new Sprite());
         this.firstIconParent.x = _loc1_.x;
         this.firstIconParent.y = _loc1_.y;
         this.leftArea.addChild(this.firstName = new Label("",TextFormatLib.format_0xffb932_14px_verdana));
         this.firstName.x = _loc1_.x + 35;
         this.firstName.y = _loc1_.y + 70;
         this.firstName.autoSize = TextFieldAutoSize.CENTER;
         this.leftArea.addChild(this.nearlyLevelBtn = new Button(Globalization.getString("bloodwar.01"),null,60));
         this.nearlyLevelBtn.x = 10;
         this.nearlyLevelBtn.y = 10;
         this.nearlyLevelBtn.visible = false;
         this.leftArea.addChild(this.allServerBtn = new Button(Globalization.getString("bloodwar.02"),null,70));
         this.allServerBtn.x = 100;
         this.allServerBtn.y = 10;
         this.allServerBtn.visible = false;
         this.leftArea.addChild(this.leftLvBg = UIManager.getUISkin("text_bg_2"));
         this.leftLvBg.x = 18;
         this.leftLvBg.y = 185;
         this.leftLvBg.setSize(194,30);
         this.leftArea.addChild(this.leftLvTxt = new Label("",TextFormatLib.format_0xFF0000_12px_s));
         this.leftArea.addChild(this.leftLevelTxt = new Label("",TextFormatLib.format_0xFF0000_12px_s));
         this.leftArea.addChild(this.leftStarTxt = new Label("",TextFormatLib.format_0xFF0000_12px_s));
         this.leftLvTxt.y = this.leftLevelTxt.y = this.leftStarTxt.y = 190;
         this.leftLvTxt.x = 35;
         this.leftLevelTxt.x = 95;
         this.leftStarTxt.x = 150;
         this.leftArea.addChild(_loc1_ = UIManager.getUISkin("black_bg3"));
         (_loc1_ as UISkin).setSize(226,265);
         _loc1_.x = 5;
         _loc1_.y = 220;
         this.leftArea.addChild(this.userList = new List(220,76,new ClassFactory(UserListItem),2));
         this.userList.x = 8;
         this.userList.y = 224;
         this.leftArea.addChild(this.usersPageNav = new PageNavigatorEnhance());
         this.usersPageNav.x = 64;
         this.usersPageNav.y = 460;
         this.leftArea.addChild(this.currentPlace = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.currentPlace.x = 60;
         this.currentPlace.y = 485;
         addChild(this.leftToSmall = new Button("",null,16,UIManager.getMultiUISkin("BloodWarIcon8")));
         this.leftToSmall.x = 236;
         this.leftToSmall.y = 192;
         addChild(this.leftToResize = new Button("",null,16,UIManager.getMultiUISkin("BloodWarIcon9")));
         this.leftToResize.x = 0;
         this.leftToResize.y = this.leftToSmall.y;
         this.leftToResize.visible = false;
         this.leftUpArea.addChild(_loc3_ = UIManager.getUISkin("BloodWarIcon4"));
         _loc3_.x = 0;
         _loc3_.y = 0;
         this.leftUpArea.addChild(_loc2_ = UIManager.getUISkin("BloodWarIcon3"));
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y + 30;
         this.leftUpArea.addChild(this.bestResult = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.bestResult.x = _loc3_.x + 70;
         this.bestResult.y = _loc3_.y + 2;
         this.leftUpArea.addChild(this.currentResult = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.currentResult.x = this.bestResult.x;
         this.currentResult.y = _loc2_.y + 2;
         this.leftUpArea.addChild(this.remainStar = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.remainStar.x = this.currentResult.x;
         this.remainStar.y = this.currentResult.y + 30;
         this.centerUpArea.addChild(_loc1_ = UIManager.getUISkin("BloodWarIcon6"));
         (_loc1_ as UISkin).setSize(325,35);
         _loc1_.x = 0;
         _loc1_.y = 0;
         this.centerUpArea.addChild(this.remainCount = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.remainCount.x = 120;
         this.remainCount.y = 10;
         this.centerUpArea.addChild(this.addCount = new Button(Globalization.getString("bloodwar.37"),null,70));
         this.addCount.x = 80;
         this.addCount.y = 30;
         this.centerUpArea.addChild(this.reChallegeBtn = new Button(Globalization.getString("bloodwar.35"),null,70));
         this.reChallegeBtn.x = this.addCount.x + 80;
         this.reChallegeBtn.y = this.addCount.y;
         this.addCount.visible = this.reChallegeBtn.visible = false;
         this.centerUpArea.addChild(this.continueArea = new Sprite());
         this.continueArea.x = 40;
         this.continueArea.y = 50;
         this.continueArea.addChild(_loc1_ = UIManager.getUISkin("black_bg"));
         (_loc1_ as UISkin).setSize(340,80);
         this.continueArea.addChild(this.continueLabel1 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.continueLabel1.x = 80;
         this.continueLabel1.y = 7;
         this.continueArea.addChild(this.continueLabel2 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.continueLabel2.x = this.continueLabel1.x;
         this.continueLabel2.y = this.continueLabel1.y + 25;
         this.continueArea.addChild(this.continueLabel3 = new Label("",TextFormatLib.format_0xFF0000_12px_s));
         this.continueLabel3.x = this.continueLabel1.x;
         this.continueLabel3.y = this.continueLabel2.y + 25;
         this.rightUpArea.addChild(_loc1_ = UIManager.getUISkin("black_bg4"));
         (_loc1_ as UISkin).setSize(282,85);
         this.rightUpArea.addChild(this.msgListSc = new ScrollPane(282,85));
         this.msgListText = new TextField();
         this.msgListText.selectable = false;
         this.msgListSc.addToPane(this.msgListTextCoor);
         this.msgListText.width = 275;
         this.msgListText.wordWrap = true;
         this.msgListTextCoor.addChild(this.msgListText);
         this.msgListTextCoor.mouseEnabled = false;
         this.centerDownArea.addChild(_loc1_ = UIManager.getUISkin("BloodWarIcon7"));
         _loc1_.x = 0;
         _loc1_.y = 0;
         this.centerDownArea.addChild(this.currentAttribute = new Label(Globalization.getString("bloodwar.17"),TextFormatLib.format_0xffb932_14px_verdana));
         this.currentAttribute.x = 80;
         this.currentAttribute.y = 5;
         this.centerDownArea.addChild(_loc1_ = UIManager.getUISkin("line2"));
         (_loc1_ as UISkin).setSize(220,2);
         _loc1_.x = 5;
         _loc1_.y = 27;
         this.centerDownArea.addChild(this.attackAddon = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.attackAddon.x = 15;
         this.attackAddon.y = 30;
         this.centerDownArea.addChild(this.defenceAddon = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.defenceAddon.x = this.attackAddon.x + 115;
         this.defenceAddon.y = this.attackAddon.y;
         this.centerDownArea.addChild(this.bloodAddon = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.bloodAddon.x = this.attackAddon.x;
         this.bloodAddon.y = 60;
         this.centerDownArea.addChild(this.energyAddon = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.energyAddon.x = this.defenceAddon.x;
         this.energyAddon.y = this.bloodAddon.y;
         this.btnsArea.addChild(this.closeBtn = new Button("",null,80,UIManager.getMultiUISkin("btn_return")));
         this.btnsArea.addChild(this.partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner")));
         this.partnerBtn.setToolTip(Globalization.getString("button.2"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.formationBtn = new ImgButton(UIManager.getMultiUISkin("formation")));
         this.formationBtn.setToolTip(Globalization.getString("button.4"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.stoneBtn = new ImgButton(UIManager.getMultiUISkin("mainGem")));
         this.stoneBtn.setToolTip(Globalization.getString("button.11"),UISprite.RIGHT_MIDDLE);
         this.btnsArea.addChild(this.helpBtn = new Button("",null,80,UIManager.getMultiUISkin("soul_Help_button"))) as Button;
         this.closeBtn.x = 0;
         this.stoneBtn.x = this.closeBtn.x - 60;
         this.formationBtn.x = this.stoneBtn.x - 60;
         this.partnerBtn.x = this.formationBtn.x - 60;
         this.helpBtn.x = this.partnerBtn.x - 60;
         this.stoneBtn.y = this.helpBtn.y = this.closeBtn.y = this.formationBtn.y = this.partnerBtn.y = 10;
         this.formationBtn.y -= 5;
         this.stoneBtn.y -= 7;
         this.stageResize();
         AppFacade.instance.registerMediator(new BloodWarMediator(BloodWarMediator.NAME,this));
      }
      
      public function initRoles(param1:Array) : void
      {
         var _loc3_:Object = null;
         var _loc4_:PlayerInfo = null;
         var _loc5_:Array = null;
         var _loc6_:* = 0;
         var _loc7_:Point = null;
         var _loc8_:Object = null;
         var _loc2_:Class = getDefinitionByName("train.map.player.HeroRole") as Class;
         for each(_loc3_ in this.roles)
         {
            _loc4_ = _loc3_.info;
            _loc3_.dispose();
            _loc3_.parent && _loc3_.parent.removeChild(_loc3_);
            delete this.roles[_loc4_.uid];
            delete this.allRoles[_loc4_.uid];
         }
         _loc5_ = [];
         _loc6_ = 0;
         for each(_loc3_ in param1)
         {
            _loc4_ = new PlayerInfo();
            _loc4_.uid = _loc3_.uid;
            _loc4_.uniqueId = _loc4_.uid.toString();
            _loc4_.type = PlayerType.human;
            _loc4_.name = _loc3_.uname;
            _loc4_.typeid = XmlManager.roleConfHash[_loc3_.utid].@imgID;
            _loc4_.roleTemplateID = _loc3_.utid;
            _loc7_ = this.rolesPosition[_loc6_++];
            _loc8_ = new _loc2_();
            _loc8_.info = _loc4_;
            _loc8_.head.setTxtColor(16772489);
            _loc8_.initRole(_loc4_.typeid,_loc4_.roleTemplateID,_loc4_.dress);
            _loc8_.x = _loc7_.x;
            _loc8_.y = _loc7_.y;
            this.humanArea.addChild(_loc8_ as DisplayObject);
            this.roles[_loc4_.uid] = _loc8_;
            this.allRoles[_loc4_.uid] = _loc8_;
            _loc5_.push(_loc8_);
         }
         if(_loc5_.length == 3)
         {
            this.humanArea.addChild(_loc5_[1]);
            this.humanArea.addChild(_loc5_[0]);
            this.humanArea.addChild(_loc5_[2]);
         }
      }
      
      public function stageResize() : void
      {
         this.bgArea.x = this.bgArea.y = 0;
         this.humanArea.x = this.humanArea.y = 0;
         this.leftArea.x = 0;
         this.leftArea.y = 0;
         this.leftUpArea.x = 240;
         this.centerUpArea.x = 450;
         this.centerDownArea.x = (Core.stgW >> 1) - 120;
         this.centerDownArea.y = Core.stgH - 85;
         this.rightUpArea.x = Core.stgW - 280;
         this.btnsArea.x = Core.stgW - 100;
         this.btnsArea.y = Core.stgH - 80;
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
      
      public function hiddenLeft() : void
      {
         this.leftArea.visible = false;
         this.leftToSmall.visible = false;
         this.leftToResize.visible = true;
      }
      
      public function showLeft() : void
      {
         this.leftArea.visible = true;
         this.leftToSmall.visible = true;
         this.leftToResize.visible = false;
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
         AppFacade.instance.removeMediator(BloodWarMediator.NAME);
         this.onClose && this.onClose();
         super.dispose();
      }
      
      public function showArmies() : void
      {
         var cur:Object = null;
         var info:PlayerInfo = null;
         var i:int = 0;
         var xml:XML = null;
         var img:XML = null;
         var p:Point = null;
         var role:Object = null;
         var ClassReference:Class = getDefinitionByName("train.map.player.HeroRole") as Class;
         var proxy:BloodWarProxy = AppFacade.instance.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         for each(cur in this.armies)
         {
            info = cur.info;
            cur.dispose();
            cur.parent && cur.parent.removeChild(cur);
            delete this.armies[info.uniqueId];
            delete this.allRoles[info.uniqueId];
         }
         this.armisArr = [];
         i = 0;
         for each(cur in proxy.currentAmies)
         {
            xml = XmlManager.armyConf.army.(@id == cur.armyId)[0];
            img = XmlManager.blood_role_img.blood_role_img.(@id == cur.armyId)[0];
            p = this.rolesPositionArmy[i];
            info = new PlayerInfo();
            info.uid = cur.armyId;
            info.uniqueId = "army_" + cur.armyId + i;
            info.type = PlayerType.teamTownBoss;
            info.name = xml.@name;
            info.typeid = img.@imgid;
            info.roleTemplateID = cur.utid;
            role = new ClassReference();
            role.info = info;
            role.head.setTxtColor(16772489);
            role.initRole(info.typeid,info.roleTemplateID,info.dress,4,1);
            role.x = p.x;
            role.y = p.y;
            this.humanArea.addChild(role as DisplayObject);
            this.armies[info.uniqueId] = role;
            this.armisArr.push(role);
            this.allRoles[info.uniqueId] = role;
            i++;
         }
      }
      
      public function showEffect(param1:Object) : void
      {
         var _loc2_:MovieClip = AssetManager.getMc("meffect_2");
         addChild(this.effect = new LoopTimeMovieClip(_loc2_,"BLOODWAR_SELECT_EFFECT2_OVER",1,true,param1,true));
         var _loc3_:DisplayObject = this.armisArr[param1.index];
         this.effect.x = _loc3_.x + 20;
         this.effect.y = _loc3_.y;
      }
      
      protected function onEffectEnd(param1:Event) : void
      {
      }
      
      protected function onTest(param1:Event) : void
      {
      }
      
      public function showAllocaEffect(param1:Point, param2:int, param3:int) : void
      {
         var _loc4_:Array = [this.attackAddon,this.defenceAddon,this.bloodAddon,this.energyAddon];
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

