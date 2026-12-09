package servicechallengeworship.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.seeObjectInfo.command.OtherHeroesGroupData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import mx.utils.StringUtil;
   import servicechallengeworship.util.FormationPersonSlotWorld;
   import servicechallengeworship.util.HeroTips;
   import servicechallengeworship.util.IconSlotWorld;
   import servicechallengeworship.util.WorldBossIcon;
   import util.Globalization;
   
   public class FightFormationComp extends UISprite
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
      
      public var label_winCondition:Label;
      
      public var txt_winCondition:Label;
      
      public var okNotice:UISkin;
      
      public var headPos:Icon;
      
      private var bossLv:int;
      
      private var htidHero:int;
      
      public var heroes:Vector.<IconSlotWorld> = new Vector.<IconSlotWorld>();
      
      public var npcs:Vector.<WorldBossIcon> = new Vector.<WorldBossIcon>();
      
      private var _tips:HeroTips;
      
      private var smallLevel:int;
      
      private var isReally:int;
      
      private var changeTimes:Label;
      
      private var leftChampTime:int;
      
      public function FightFormationComp()
      {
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
         this.btn_startPK = new Button("",null,114,UIManager.getMultiUISkin("btn_battle"));
         this.btn_startPK.x = 418;
         this.btn_startPK.y = 238;
         this.btn_startPK.setSize(114,48);
         addChild(this.btn_startPK);
         this.btn_startPK.addEventListener(MouseEvent.CLICK,this.btn_startPKHandler);
         var _loc2_:UISkin = UIManager.getUISkin("header");
         _loc2_.x = 30;
         _loc2_.y = 215;
         addChild(_loc2_);
         this.headPos = new Icon();
         this.headPos.setMask(70,70);
         this.headPos.x = 30;
         this.headPos.y = 215;
         addChild(this.headPos);
         this.txt_monsterLV = new Label("",new TextFormat("Verdana",14,ColorLib.orange));
         this.txt_monsterLV.x = 107;
         this.txt_monsterLV.y = 230;
         this.txt_monsterLV.width = 40;
         addChild(this.txt_monsterLV);
         this.txt_monsterName = new Label("",new TextFormat("Verdana",14,ColorLib.orange));
         this.txt_monsterName.x = 157;
         this.txt_monsterName.y = 230;
         this.txt_monsterName.width = 107;
         addChild(this.txt_monsterName);
         this.changeTimes = new Label("",TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.changeTimes.x = 380;
         this.changeTimes.y = 215;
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
         this._tips = new HeroTips();
         this._tips.visible = false;
         this.addChild(this._tips);
      }
      
      private function btn_startPKHandler(param1:MouseEvent) : void
      {
         if(this.leftChampTime > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_FIGHTWITH_CHAMP);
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
      
      public function setBossData(param1:Array, param2:String, param3:int, param4:String, param5:int, param6:Boolean = false) : void
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         this.leftChampTime = param5;
         var _loc7_:int = 0;
         while(_loc7_ < param1.length)
         {
            _loc10_ = int(param1[_loc7_].data.htid);
            for(_loc12_ in param1[_loc7_].formation)
            {
               _loc11_ = int(_loc12_);
            }
            Icon(this.npcs[_loc11_]).scaleX = -1;
            this.npcs[_loc11_].data = param1[_loc7_].data;
            this.npcs[_loc11_].curDay = param3;
            if(param1[_loc7_].data.htid >= 11001 && param1[_loc7_].data.htid <= 11006)
            {
               this.bossLv = param1[_loc7_].data.level;
               this.htidHero = param1[_loc7_].data.htid;
            }
            this.npcs[_loc11_].bossName = param4;
            Icon(this.npcs[_loc11_]).addEventListener(MouseEvent.ROLL_OVER,this.mouseRollHandler);
            Icon(this.npcs[_loc11_]).addEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
            Icon(this.npcs[_loc11_]).setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(_loc10_)));
            if(param6)
            {
               Icon(this.npcs[_loc11_]).buttonMode = true;
               Icon(this.npcs[_loc11_]).addEventListener(MouseEvent.CLICK,this.lookDetailHandler);
            }
            _loc7_++;
         }
         var _loc8_:String = HeroDataUtil.indexHeroBigHeadImgBytid(this.htidHero);
         var _loc9_:String = UrlManager.getHeroUrl(_loc8_);
         this.headPos.setData(_loc9_);
         this.txt_monsterLV.text = "Lv" + this.bossLv.toString();
         this.txt_monsterName.text = param4;
         this.changeTimes.htmlText = StringUtil.substitute(Globalization.getString("peeknessFight.9"),param5);
      }
      
      private function lookDetailHandler(param1:MouseEvent) : void
      {
         var _loc2_:OtherHeroesGroupData = new OtherHeroesGroupData();
         var _loc3_:Object = new Object();
         _loc3_[0] = param1.currentTarget.data;
         _loc2_.setData(_loc3_,"",0,0,0,0,0);
         var _loc4_:Object = new Object();
         _loc4_.userHeros = _loc2_;
         _loc4_.hireHero = true;
         var _loc5_:ModuleParams = new ModuleParams(ModuleName.module_SeeUserInfo,ModuleParams.act_Open,_loc4_);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         this._tips.visible = false;
      }
      
      private function mouseRollHandler(param1:MouseEvent) : void
      {
         this._tips.setData(param1.currentTarget.data,param1.currentTarget.bossName,param1.currentTarget.curDay);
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

