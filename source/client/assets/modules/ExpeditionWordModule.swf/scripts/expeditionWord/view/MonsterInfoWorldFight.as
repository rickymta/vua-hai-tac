package expeditionWord.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import format.view.HeroTips;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.expeditionWorld.ExpeditionWorldManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class MonsterInfoWorldFight extends UISprite
   {
      
      private var info_formation_bg:UISkin;
      
      private var my_bg:UISkin;
      
      private var boss_bg:UISkin;
      
      private var my_bj:UISkin;
      
      private var enemy_bj:UISkin;
      
      public var my_fomation:Label;
      
      public var enemy_fomation:Label;
      
      public var enemy_name:Label;
      
      public var info_bg:UISkin;
      
      public var prize_bg:UISkin;
      
      public var prize_title_bg:UISkin;
      
      public var btn_startPK:Button;
      
      public var label_winPrize:Label;
      
      public var txt_monsterLV:Label;
      
      public var txt_monsterName:Label;
      
      public var txt_monsterDesc:Label;
      
      public var txt_forceTxe:Label;
      
      public var label_winCondition:Label;
      
      public var txt_winCondition:Label;
      
      public var okNotice:UISkin;
      
      public var headPos:Icon;
      
      private var bossLv:int;
      
      private var htidHero:int;
      
      public var heroes:Vector.<IconSlotWorld> = new Vector.<IconSlotWorld>();
      
      public var npcs:Vector.<WorldBossIcon> = new Vector.<WorldBossIcon>();
      
      private var _tips:HeroTips;
      
      private var dexingbeilv:Label;
      
      private var jifenchengji:Label;
      
      private var smallLevel:int;
      
      private var isReally:int;
      
      private var changeTimes:Label;
      
      public var skipMovieCB:CheckBox;
      
      private var canSkipMovie:Boolean;
      
      public function MonsterInfoWorldFight()
      {
         var _loc8_:int = 0;
         var _loc9_:Label = null;
         super();
         this.enemy_name = new Label("",TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         this.enemy_name.y = -65;
         this.enemy_name.x = 0;
         this.enemy_name.width = 600;
         this.enemy_name.autoSize = "center";
         addChild(this.enemy_name);
         this.info_formation_bg = UIManager.getUISkin("group_bg");
         this.info_formation_bg.x = 0;
         this.info_formation_bg.y = 0;
         this.info_formation_bg.setSize(599,197);
         addChild(this.info_formation_bg);
         this.my_bg = UIManager.getUISkin("copy_for_bg");
         this.my_bg.x = 20;
         this.my_bg.y = 16;
         addChild(this.my_bg);
         this.boss_bg = UIManager.getUISkin("copy_for_bg");
         this.boss_bg.x = 400;
         this.boss_bg.y = 16;
         addChild(this.boss_bg);
         var _loc1_:UISkin = UIManager.getUISkin("vs");
         _loc1_.x = 222;
         _loc1_.y = 36;
         addChild(_loc1_);
         this.my_fomation = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.my_fomation.x = 190;
         this.my_fomation.y = 155;
         this.my_fomation.width = 50;
         addChild(this.my_fomation);
         this.enemy_fomation = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.enemy_fomation.x = 367;
         this.enemy_fomation.y = 155;
         this.enemy_fomation.width = 50;
         addChild(this.enemy_fomation);
         this.info_bg = UIManager.getUISkin("text_bg");
         this.info_bg.setSize(609,82);
         this.info_bg.x = 0;
         this.info_bg.y = 211;
         addChild(this.info_bg);
         this.prize_bg = UIManager.getUISkin("text_bg");
         this.prize_bg.setSize(479,82);
         this.prize_bg.x = 0;
         this.prize_bg.y = 306;
         addChild(this.prize_bg);
         this.btn_startPK = new Button("",null,114,UIManager.getMultiUISkin("btn_battle"));
         this.btn_startPK.x = 481;
         this.btn_startPK.y = 340;
         this.btn_startPK.setSize(114,48);
         addChild(this.btn_startPK);
         this.btn_startPK.addEventListener(MouseEvent.CLICK,this.btn_startPKHandler);
         this.prize_title_bg = UIManager.getUISkin("title_bg_2");
         this.prize_title_bg.setSize(74,26);
         this.prize_title_bg.x = -16;
         this.prize_title_bg.y = 295;
         addChild(this.prize_title_bg);
         this.label_winPrize = new Label(Globalization.getString("copy.10"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.label_winPrize.x = -10;
         this.label_winPrize.y = 298;
         this.label_winPrize.width = 50;
         addChild(this.label_winPrize);
         var _loc2_:UISkin = UIManager.getUISkin("header");
         _loc2_.x = 30;
         _loc2_.y = 215;
         addChild(_loc2_);
         this.headPos = new Icon();
         this.headPos.setMask(70,70);
         this.headPos.x = 30;
         this.headPos.y = 215;
         addChild(this.headPos);
         this.txt_monsterLV = new Label("",TextFormatLib.format_0xFFF5CE_14px_s,[FilterLib.glow_0x272727]);
         this.txt_monsterLV.x = 107;
         this.txt_monsterLV.y = 215;
         this.txt_monsterLV.width = 40;
         addChild(this.txt_monsterLV);
         this.txt_monsterName = new Label("",TextFormatLib.format_0xFFF5CE_14px_s,[FilterLib.glow_0x272727]);
         this.txt_monsterName.x = 157;
         this.txt_monsterName.y = 215;
         this.txt_monsterName.width = 107;
         addChild(this.txt_monsterName);
         this.txt_monsterDesc = new Label("",TextFormatLib.format_0xFFF5CE_14px_s,[FilterLib.glow_0x272727]);
         this.txt_monsterDesc.x = 107;
         this.txt_monsterDesc.y = 238;
         addChild(this.txt_monsterDesc);
         this.txt_forceTxe = new Label("",TextFormatLib.format_0xFFF5CE_14px_s,[FilterLib.glow_0x272727]);
         this.txt_forceTxe.x = 54;
         this.txt_forceTxe.y = 238;
         this.txt_forceTxe.multiline = true;
         this.txt_forceTxe.wordWrap = true;
         this.txt_forceTxe.width = 270;
         addChild(this.txt_forceTxe);
         this.changeTimes = new Label("",TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.changeTimes.x = 380;
         this.changeTimes.y = 241;
         addChild(this.changeTimes);
         var _loc3_:UISkin = UIManager.getUISkin("line");
         _loc3_.width = 270;
         _loc3_.x = 107;
         _loc3_.y = 263;
         addChild(_loc3_);
         this.label_winCondition = new Label(Globalization.getString("copy.13"),TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.label_winCondition.x = 103;
         this.label_winCondition.y = 267;
         this.label_winCondition.width = 59;
         addChild(this.label_winCondition);
         this.txt_winCondition = new Label(Globalization.getString("push.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_winCondition.x = 187;
         this.txt_winCondition.y = 267;
         addChild(this.txt_winCondition);
         this.createHeroSlot();
         this.createBossSlot();
         this.my_bj = UIManager.getUISkin("my");
         this.my_bj.x = 5;
         this.my_bj.y = 14;
         addChild(this.my_bj);
         this.enemy_bj = UIManager.getUISkin("enemy");
         this.enemy_bj.x = 547;
         this.enemy_bj.y = 14;
         addChild(this.enemy_bj);
         var _loc4_:UISkin = UIManager.getUISkin("expeditionStar");
         _loc4_.x = 50;
         _loc4_.y = 326;
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("star");
         _loc5_.x = 140;
         _loc5_.y = 332;
         addChild(_loc5_);
         this.dexingbeilv = new Label("",TextFormatLib.format_0xFFF5CE_20px_song,[FilterLib.glow_0x272727]);
         this.dexingbeilv.x = 167;
         this.dexingbeilv.y = 331;
         addChild(this.dexingbeilv);
         var _loc6_:UISkin = UIManager.getUISkin("expeditionGrade");
         _loc6_.x = 240;
         _loc6_.y = 317;
         addChild(_loc6_);
         this.jifenchengji = new Label("",TextFormatLib.format_0xFFF5CE_20px_song,[FilterLib.glow_0x272727]);
         this.jifenchengji.x = 335;
         this.jifenchengji.y = 331;
         addChild(this.jifenchengji);
         this.skipMovieCB = new CheckBox(Globalization.getString("copy.skipbattle"),TextFormatLib.format_0xFFED89_12px);
         this.skipMovieCB.x = 497;
         this.skipMovieCB.y = 321;
         this.skipMovieCB.textFilters = [FilterLib.glow_0x272727];
         this.skipMovieCB.isCheck = ExpeditionWorldManager.skipMovie;
         addChild(this.skipMovieCB);
         this.skipMovieCB.addEventListener(MouseEvent.CLICK,this.skipCBClickHandler);
         var _loc7_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         this.canSkipMovie = _loc7_.getStrongSkipMovie();
         _loc8_ = this.getVipLimit();
         if(!this.canSkipMovie)
         {
            this.skipMovieCB.isCheck = false;
            this.skipMovieCB.enabled = false;
            _loc9_ = new Label("");
            addChild(_loc9_);
            _loc9_.defaultTextFormat = TextFormatLib.red_12px;
            _loc9_.text = StringUtil.substitute(Globalization.getString("expeditionWorld.138"),_loc8_);
            _loc9_.x = 493;
            _loc9_.y = 298;
         }
         else
         {
            this.skipMovieCB.enabled = true;
         }
         this._tips = new HeroTips();
         this._tips.visible = false;
         this.addChild(this._tips);
      }
      
      private function getVipLimit() : int
      {
         var _loc2_:XML = null;
         var _loc1_:int = 0;
         for each(_loc2_ in XmlManager.vipConfing.children())
         {
            if(int(_loc2_.@strongskip) == 1)
            {
               _loc1_ = int(_loc2_.@level);
               break;
            }
         }
         return _loc1_;
      }
      
      protected function skipCBClickHandler(param1:MouseEvent) : void
      {
         ExpeditionWorldManager.skipMovie = !ExpeditionWorldManager.skipMovie;
      }
      
      private function btn_startPKHandler(param1:MouseEvent) : void
      {
         if(this.isReally > 0)
         {
            ExpeditionWorldManager.canSkipMovie = this.canSkipMovie && Boolean(ExpeditionWorldManager.skipMovie);
            AppFacade.instance.sendNotification(NoticeConst.CS_STARTPKWORLDTION,this.smallLevel);
            AppFacade.instance.sendNotification(NoticeConst.CLOSE_MONSTER_INFOWIN_WORLD_WIN);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("expeditionWorld.49"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function createHeroSlot() : void
      {
         var _loc3_:int = 0;
         var _loc4_:IconSlotWorld = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc4_ = new IconSlotWorld();
               _loc4_.index = _loc1_;
               _loc4_.x = 34 + (2 - _loc2_) * 51;
               _loc4_.y = 28 + _loc3_ * 51;
               _loc4_.setState(FormationPersonSlotWorld.STATE_OPEN);
               _loc4_.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
               _loc4_.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
               addChild(_loc4_);
               this.heroes.push(_loc4_);
               _loc1_++;
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.heroes.length)
         {
            this.heroes[_loc2_].setStopDraging();
            _loc2_++;
         }
      }
      
      private function startDragHandler(param1:Event) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.heroes.length)
         {
            this.heroes[_loc2_].setDraging();
            _loc2_++;
         }
      }
      
      public function setBossData(param1:Object, param2:String, param3:int, param4:int, param5:int, param6:int, param7:int = 2) : void
      {
         var _loc8_:* = undefined;
         var _loc9_:XML = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc16_:* = undefined;
         this.smallLevel = param4 * 3 + param7;
         this.isReally = param5 + param6;
         for(_loc8_ in param1)
         {
            _loc16_ = param1[_loc8_].htid;
            Icon(this.npcs[_loc8_]).scaleX = -1;
            this.npcs[_loc8_].data = param1[_loc8_];
            if(param1[_loc8_].htid >= 11001 && param1[_loc8_].htid <= 11006)
            {
               this.bossLv = param1[_loc8_].level;
               this.htidHero = param1[_loc8_].htid;
            }
            this.npcs[_loc8_].bossName = param2;
            Icon(this.npcs[_loc8_]).addEventListener(MouseEvent.ROLL_OVER,this.mouseRollHandler);
            Icon(this.npcs[_loc8_]).addEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
            Icon(this.npcs[_loc8_]).setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(_loc16_)));
         }
         _loc9_ = XmlManager.strongWorldXml.children()[0];
         _loc11_ = [];
         _loc12_ = [];
         _loc13_ = [];
         if(param7 == 0)
         {
            this.txt_monsterDesc.text = Globalization.getString("expeditionWorld.48");
            this.txt_monsterDesc.textColor = 4517672;
            this.txt_forceTxe.textColor = 4517672;
            this.dexingbeilv.textColor = 4517672;
            this.jifenchengji.textColor = 4517672;
            _loc10_ = _loc9_.@easyRewardBase;
         }
         else if(param7 == 1)
         {
            this.txt_monsterDesc.text = Globalization.getString("expeditionWorld.47");
            this.txt_monsterDesc.textColor = 4713980;
            this.txt_forceTxe.textColor = 4713980;
            this.dexingbeilv.textColor = 4713980;
            this.jifenchengji.textColor = 4713980;
            _loc10_ = _loc9_.@normalRewardBase;
         }
         else
         {
            this.txt_monsterDesc.text = Globalization.getString("expeditionWorld.46");
            this.txt_monsterDesc.textColor = 16732924;
            this.txt_forceTxe.textColor = 16732924;
            this.dexingbeilv.textColor = 16732924;
            this.jifenchengji.textColor = 16732924;
            _loc10_ = _loc9_.@hardRewardBase;
         }
         _loc11_ = _loc10_.split(",");
         _loc12_ = String(_loc9_.@tips).split(",");
         _loc13_ = _loc11_[param4].split("|");
         this.enemy_name.text = _loc12_[param4 * 2];
         var _loc14_:String = HeroDataUtil.indexHeroBigHeadImgBytid(this.htidHero);
         var _loc15_:String = UrlManager.getHeroUrl(_loc14_);
         this.headPos.setData(_loc15_);
         this.txt_monsterLV.text = "Lv" + this.bossLv.toString();
         this.txt_monsterName.text = param2;
         this.txt_forceTxe.text = StringUtil.substitute(Globalization.getString("expeditionWorld.51"),param3.toString());
         this.dexingbeilv.text = String("×" + _loc13_[0]);
         this.jifenchengji.text = String("×" + _loc13_[1]);
         this.changeTimes.htmlText = StringUtil.substitute(Globalization.getString("expeditionWorld.50"),param6 + param5);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         this._tips.visible = false;
      }
      
      private function mouseRollHandler(param1:MouseEvent) : void
      {
         this._tips.setData(param1.currentTarget.data,param1.currentTarget.bossName);
         this._tips.x = param1.currentTarget.x;
         this._tips.y = param1.currentTarget.y + 50;
         this._tips.visible = true;
      }
      
      private function createBossSlot() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Icon = null;
         this.npcs.length = 0;
         var _loc1_:int = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = new WorldBossIcon();
               _loc3_.x = 33 + _loc1_ * 51;
               _loc3_.y = 27 + _loc2_ * 51;
               addChild(_loc3_);
               this.npcs.push(_loc3_);
               _loc3_.x += 428;
               _loc2_++;
            }
            _loc1_++;
         }
      }
   }
}

