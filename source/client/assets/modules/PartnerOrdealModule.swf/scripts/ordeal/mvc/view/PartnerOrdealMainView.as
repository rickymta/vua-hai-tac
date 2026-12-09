package ordeal.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.PertnerInfo;
   import ordeal.mvc.data.TrialLevelData;
   import ordeal.mvc.module.PertnerOrdealMainMediator;
   import ordeal.mvc.view.ui.BossUI;
   import ordeal.mvc.view.ui.ChooseLevelUI;
   import ordeal.mvc.view.ui.MonsterUI;
   import util.Globalization;
   
   public class PartnerOrdealMainView extends ModulePart
   {
      
      private static const NAME:String = "ordeal.mvc.view.PartnerOrdealMainView";
      
      public var monsterList:Array;
      
      public var shopBtn:ImgButton;
      
      public var helpBtn:ImgButton;
      
      public var bagBtn:ImgButton;
      
      public var partnerBtn:ImgButton;
      
      private var _monsterSpt:UISprite;
      
      private var _tf_Star:Label;
      
      private var _btn_reset:Button;
      
      private var _btn_getGift:Button;
      
      private var _chooseList:ChooseLevelUI;
      
      private var _tf_level:UISprite;
      
      private var _tipSpt:UISprite;
      
      private var _tf_dis:Label;
      
      private var _buttonSpt:UISprite;
      
      private var _tf_tip:Label;
      
      public function PartnerOrdealMainView()
      {
         super();
         this.isLive = false;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var mc:MovieClip;
         var backBtn:ImgButton;
         var uiskin:UISkin;
         var bgSkin:UISkin;
         var skin:UISkin;
         var bg:UISkin = UIManager.getUISkin("BG_pertner");
         this.addChild(bg);
         mc = AssetManager.getMc("pertner_bg_mc");
         this.addChild(mc);
         mc.x = 626;
         mc.y = 328;
         this._chooseList = new ChooseLevelUI();
         this.addChild(this._chooseList);
         this._chooseList.x = 514;
         this._chooseList.y = 541;
         this._buttonSpt = new UISprite();
         this.addChild(this._buttonSpt);
         this._buttonSpt.x = 950;
         this._buttonSpt.x = Core.stgW - 320;
         this.shopBtn = new ImgButton(UIManager.getMultiUISkin("btn_shop"));
         this._buttonSpt.addChild(this.shopBtn);
         this.shopBtn.x = 116;
         this.shopBtn.y = 0;
         this.helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this._buttonSpt.addChild(this.helpBtn);
         this.helpBtn.x = -5;
         this.helpBtn.y = 5;
         this.bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this._buttonSpt.addChild(this.bagBtn);
         this.bagBtn.x = 196;
         this.bagBtn.y = -2;
         this.partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner"));
         this._buttonSpt.addChild(this.partnerBtn);
         this.partnerBtn.x = 64;
         this.partnerBtn.y = 5;
         backBtn = new ImgButton(UIManager.getMultiUISkin("exitArenaBtn"));
         this._buttonSpt.addChild(backBtn);
         backBtn.x = 250;
         backBtn.y = -5;
         backBtn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            GameScene.closeScene(GameScene.PERTNERORDEAL);
            var _loc2_:* = GlobalDataManager.instance.heroInfo;
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.PARTNER_TRIAL_RANK_WINDOW,ModuleParams.act_Close));
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
         });
         uiskin = UIManager.getUISkin("tf_text_title");
         this.addChild(uiskin);
         uiskin.x = 35;
         uiskin.y = 15;
         uiskin = UIManager.getUISkin("tf_text_di");
         this.addChild(uiskin);
         uiskin.x = 50;
         uiskin.y = 65;
         uiskin = UIManager.getUISkin("tf_text_guan");
         this.addChild(uiskin);
         uiskin.x = 50 + 2 * 48;
         uiskin.y = 65;
         this._tf_level = new UISprite();
         uiskin = UIManager.getUISkin("tf_text_1");
         this._tf_level.addChild(uiskin);
         this.addChild(this._tf_level);
         this._tf_level.x = 50 + 48;
         this._tf_level.y = 65;
         uiskin = UIManager.getUISkin("tf_sumStar");
         this.addChild(uiskin);
         uiskin.x = 40;
         uiskin.y = 118;
         this._tf_Star = new Label("24",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.addChild(this._tf_Star);
         this._tf_Star.x = uiskin.x + uiskin.width;
         this._tf_Star.y = 115;
         uiskin = UIManager.getUISkin("flag_star");
         this.addChild(uiskin);
         uiskin.x = this._tf_Star.x + this._tf_Star.textWidth + 9;
         uiskin.y = 115;
         this._btn_reset = new Button(Globalization.getString("pertnerOrdeal.20"),null,100,UIManager.getMultiUISkin("button_big"));
         this.addChild(this._btn_reset);
         this._btn_reset.x = 903;
         this._btn_reset.y = 616;
         this._btn_reset.addEventListener(MouseEvent.CLICK,this.onResetHandler);
         this._btn_reset.addEventListener(MouseEvent.MOUSE_OUT,this.onResetOutHandler);
         this._btn_reset.addEventListener(MouseEvent.MOUSE_OVER,this.onResetOverHandler);
         this._btn_getGift = new Button(Globalization.getString("pertnerOrdeal.22"),null,100,UIManager.getMultiUISkin("button_big"));
         this.addChild(this._btn_getGift);
         this._btn_getGift.x = 43;
         this._btn_getGift.y = 162;
         this._btn_getGift.addEventListener(MouseEvent.CLICK,this.onGetGiftHandler);
         this._btn_getGift.addEventListener(MouseEvent.MOUSE_OUT,this.onResetOutHandler);
         this._btn_getGift.addEventListener(MouseEvent.MOUSE_OVER,this.onResetOverHandler);
         this._monsterSpt = new UISprite();
         this._monsterSpt.x = 320;
         this._monsterSpt.y = 220;
         this.addChild(this._monsterSpt);
         this._tipSpt = new UISprite();
         bgSkin = UIManager.getUISkin("info_bg");
         this._tipSpt.addChild(bgSkin);
         bgSkin.setSize(155,72);
         this._tf_dis = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._tipSpt.addChild(this._tf_dis);
         this._tf_dis.width = 140;
         this._tf_dis.wordWrap = true;
         this._tf_dis.x = 10;
         this._tf_dis.y = 5;
         skin = UIManager.getUISkin("line2");
         skin.setSize(155,2);
         skin.y = 25;
         this._tipSpt.addChild(skin);
         this._tf_tip = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._tipSpt.addChild(this._tf_tip);
         this._tf_tip.x = 10;
         this._tf_tip.y = 31;
         this._tf_tip.width = 140;
         this._tf_tip.wordWrap = true;
         this._tf_tip.text = Globalization.getString("pertnerOrdeal.34");
         this._tipSpt.x = 700;
         this._tipSpt.y = 500;
         this._tipSpt.visible = false;
         this.addChild(this._tipSpt);
         this.initMonster();
         this.initMediator();
      }
      
      protected function onResetOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Button = param1.currentTarget as Button;
         var _loc3_:PertnerInfo = LevelInfo.getInstance().pertnerData;
         var _loc4_:int = LevelInfo.getInstance().resetTime;
         var _loc5_:int = LevelInfo.getInstance().totalNum;
         if(_loc3_)
         {
            if(_loc2_ == this._btn_reset)
            {
               this._tf_tip.text = Globalization.getString("pertnerOrdeal.34");
               this._tf_dis.text = StringUtil.substitute(Globalization.getString("pertnerOrdeal.28"),_loc3_.resetTimes,_loc4_);
            }
            else
            {
               this._tf_tip.text = Globalization.getString("pertnerOrdeal.38");
               this._tf_dis.text = StringUtil.substitute(Globalization.getString("pertnerOrdeal.29"),_loc3_.dailyFetch,_loc5_);
            }
            this._tipSpt.x = _loc2_.width / 2 + _loc2_.x;
            this._tipSpt.y = _loc2_.y - this._tipSpt.height;
         }
         this._tipSpt.visible = true;
      }
      
      protected function onResetOutHandler(param1:MouseEvent) : void
      {
         this._tipSpt.visible = false;
      }
      
      protected function onGetGiftHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = LevelInfo.getInstance().bossStarRewards;
         PopUpCenter.addPopUp(PertnerOrdealStarGiftView.NAME,new PertnerOrdealStarGiftView(),true,true,_loc2_);
      }
      
      protected function onResetHandler(param1:MouseEvent) : void
      {
         var challengeXml:XMLList;
         var goldArr:Array;
         var gold:int;
         var level:int = 0;
         var event:MouseEvent = param1;
         level = LevelInfo.getInstance().level;
         var pertnerData:PertnerInfo = LevelInfo.getInstance().pertnerData;
         var challenge_num_bought:int = pertnerData.goldReset;
         var trialLevel:TrialLevelData = pertnerData.trialLevels[level];
         var star:int = trialLevel.star;
         var isPass:Boolean = trialLevel.ispass == 1;
         if(!isPass)
         {
            if(star >= 5)
            {
               PopUpCenter.confirmWin2(Globalization.getString("pertnerOrdeal.39"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
               return;
            }
         }
         else if(star >= 5)
         {
            PopUpCenter.confirmWin2(Globalization.getString("pertnerOrdeal.6"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            return;
         }
         if(!pertnerData.trialLevels[level].isHaveReward())
         {
            PopUpCenter.confirmWin2(Globalization.getString("pertnerOrdeal.23"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            return;
         }
         challengeXml = XmlManager.pertner_challenge.mountain_second_challenge;
         goldArr = String(challengeXml[0].@resetCost).split(",");
         challenge_num_bought = Math.min(goldArr.length - 1,challenge_num_bought);
         gold = int(goldArr[challenge_num_bought].split("|")[1]);
         if(pertnerData.resetTimes <= 0)
         {
            if(MainData.getInstance().userData.gold_num >= gold)
            {
               PopUpCenter.confirmWin2(StringUtil.substitute(Globalization.getString("pertnerOrdeal.7"),gold),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_PERTNERORDEAL_RESET_LEVEL,level);
               },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
            else
            {
               PopUpCenter.confirmWin2(Globalization.getString("pertnerOrdeal.8"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
         }
         else
         {
            PopUpCenter.confirmWin2(Globalization.getString("pertnerOrdeal.25"),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PERTNERORDEAL_RESET_LEVEL,level);
            },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
         }
      }
      
      private function initMonster() : void
      {
         var _loc4_:MonsterUI = null;
         var _loc5_:Object = null;
         var _loc1_:Array = [{
            "x":-98,
            "y":102
         },{
            "x":647,
            "y":103
         },{
            "x":-50,
            "y":296
         },{
            "x":606,
            "y":298
         }];
         this.monsterList = new Array();
         var _loc2_:BossUI = new BossUI("level_5");
         _loc2_.x = 281;
         _loc2_.y = 194;
         this._monsterSpt.addChild(_loc2_);
         this.monsterList.unshift(_loc2_);
         var _loc3_:* = 3;
         while(_loc3_ >= 0)
         {
            _loc4_ = new MonsterUI("level_" + (_loc3_ + 1));
            _loc5_ = _loc1_[_loc3_];
            _loc4_.x = _loc5_.x;
            _loc4_.y = _loc5_.y;
            this._monsterSpt.addChild(_loc4_);
            this.monsterList.unshift(_loc4_);
            _loc3_--;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:PertnerInfo = param1.socketData as PertnerInfo;
         var _loc3_:int = _loc2_.maxPass;
         var _loc4_:int = _loc3_ - 1 >= 0 ? int(_loc3_ - 1) : _loc3_;
         var _loc5_:TrialLevelData = LevelInfo.getInstance().pertnerData.trialLevels[_loc4_];
         var _loc6_:int = LevelInfo.getInstance().level;
         var _loc7_:Boolean = Boolean(param1.isFight);
         if(!_loc5_.isHaveReward())
         {
            _loc3_ = _loc4_;
         }
         _loc3_ = Math.min(_loc3_,LevelInfo.getInstance().tollgate() - 1);
         LevelInfo.getInstance().level = _loc3_;
         this._tf_Star.text = String(_loc2_.star);
         this._tf_dis.text = StringUtil.substitute(Globalization.getString("pertnerOrdeal.28"),_loc2_.dailyFetch,1);
         this._chooseList.setSelectedIndex(_loc3_);
         if(_loc7_)
         {
            this._chooseList.setData(_loc6_);
            AppFacade.instance.sendNotification(NoticeConst.SC_PERTNERORDEAL_LEVEL_INIT,{"level":_loc6_});
         }
         else
         {
            this._chooseList.setData(_loc3_);
         }
      }
      
      public function setLevelData(param1:Object) : void
      {
         var _loc6_:MonsterUI = null;
         var _loc2_:int = int(param1.level);
         LevelInfo.getInstance().level = _loc2_;
         var _loc3_:TrialLevelData = LevelInfo.getInstance().pertnerData.trialLevels[_loc2_];
         while(this._tf_level.numChildren)
         {
            this._tf_level.removeChildAt(0);
         }
         var _loc4_:UISkin = UIManager.getUISkin("tf_text_" + (_loc2_ + 1));
         this._tf_level.addChild(_loc4_);
         var _loc5_:int = 0;
         while(_loc5_ < this.monsterList.length)
         {
            _loc6_ = this.monsterList[_loc5_] as MonsterUI;
            _loc6_.refreshBody(_loc5_);
            _loc6_.refreshState(_loc3_.monsters[_loc5_],_loc3_.ispass == 1);
            _loc5_++;
         }
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new PertnerOrdealMainMediator(this));
      }
      
      private function removeMediator() : void
      {
         AppFacade.instance.removeMediator(PertnerOrdealMainMediator.NAME);
      }
      
      override public function dispose() : void
      {
         this.removeMediator();
         super.dispose();
      }
      
      public function setResize(param1:Number) : void
      {
         this._buttonSpt.x = param1 - 320;
      }
   }
}

