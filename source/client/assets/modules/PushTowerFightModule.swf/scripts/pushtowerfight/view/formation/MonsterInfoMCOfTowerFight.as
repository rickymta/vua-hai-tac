package pushtowerfight.view.formation
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.drag.DragSourceTypeLib;
   import game.manager.UIManager;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   import util.openModule;
   
   public class MonsterInfoMCOfTowerFight extends UISprite
   {
      
      private var info_formation_bg:UISkin;
      
      private var my_bg:UISkin;
      
      private var boss_bg:UISkin;
      
      private var my_bj:UISkin;
      
      private var enemy_bj:UISkin;
      
      private var my_fomation_bg:UISkin;
      
      private var enemy_fomation_bg:UISkin;
      
      public var my_fomation:Label;
      
      public var enemy_fomation:Label;
      
      public var enemy_name:Label;
      
      public var myFormation:UISprite;
      
      public var enemyFormation:UISprite;
      
      public var info_bg:UISkin;
      
      public var prize_bg:UISkin;
      
      public var prize_title_bg:UISkin;
      
      public var btn_forcePK:Button;
      
      public var btn_startPK:Button;
      
      public var label_winPrize:Label;
      
      public var label_exp:Label;
      
      public var label_experience:Label;
      
      public var label_yuansu:Label;
      
      public var label_nengliang:Label;
      
      public var txt_exp:Label;
      
      public var txt_experience:Label;
      
      public var txt_yuansu:Label;
      
      public var txt_nengliang:Label;
      
      public var item1:Slot;
      
      public var item2:Slot;
      
      public var item3:Slot;
      
      public var item4:Slot;
      
      public var txt_item_rate1:Label;
      
      public var txt_item_rate2:Label;
      
      public var txt_item_rate3:Label;
      
      public var txt_item_rate4:Label;
      
      public var txt_monsterLV:Label;
      
      public var txt_monsterName:Label;
      
      public var txt_monsterDesc:Label;
      
      public var label_winCondition:Label;
      
      public var txt_winCondition:Label;
      
      public var label_costMobility:Label;
      
      public var txt_costMobility:Label;
      
      public var label_limitNum:Label;
      
      public var txt_limitNum:Label;
      
      public var okNotice:UISkin;
      
      public var recruitMark:Label;
      
      public var headPos:Icon;
      
      public var skipMovieCB:CheckBox;
      
      public var heroes:Vector.<IconSlotOfTowerFight> = new Vector.<IconSlotOfTowerFight>();
      
      public var npcs:Vector.<PushTowerBossIcon> = new Vector.<PushTowerBossIcon>();
      
      private var reward1Title:Label;
      
      public var reward1:Label;
      
      private var reward2Title:Label;
      
      public var reward2:Label;
      
      private var reward3Title:Label;
      
      public var reward3:Label;
      
      private var leftList:TileList;
      
      private var leftListArea:Sprite;
      
      public var unknowIcon:UISkin;
      
      public var unknowIcon2:UISkin;
      
      public function MonsterInfoMCOfTowerFight()
      {
         var _loc1_:DisplayObject = null;
         super();
         addChild(this.leftListArea = new Sprite());
         this.enemy_name = new Label("",TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         this.enemy_name.y = -60;
         this.enemy_name.x = 220;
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
         var _loc2_:UISkin = UIManager.getUISkin("vs");
         _loc2_.x = 222;
         _loc2_.y = 36;
         addChild(_loc2_);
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
         this.okNotice = UIManager.getUISkin("ok_bj");
         this.okNotice.x = 407;
         this.okNotice.y = 227;
         addChild(this.okNotice);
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
         this.btn_startPK.x = 475;
         this.btn_startPK.y = 325;
         this.btn_startPK.setSize(114,48);
         addChild(this.btn_startPK);
         this.skipMovieCB = new CheckBox(Globalization.getString("copy.skipbattle"),TextFormatLib.format_0xFFED89_12px);
         this.skipMovieCB.x = 510;
         this.skipMovieCB.y = 303;
         this.skipMovieCB.textFilters = [FilterLib.glow_0x272727];
         this.skipMovieCB.isCheck = true;
         addChild(this.skipMovieCB);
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
         addChild(this.reward1Title = new Label(Globalization.getString("push.01"),TextFormatLib.format_0xFFB932_12px));
         this.reward1Title.x = 7;
         this.reward1Title.y = 320;
         addChild(this.reward1 = new Label("",TextFormatLib.format_0xFFFFFF_12px));
         this.reward1.x = this.reward1Title.x + 60;
         this.reward1.y = this.reward1Title.y;
         addChild(this.reward2Title = new Label(Globalization.getString("push.02"),TextFormatLib.format_0xFFB932_12px));
         this.reward2Title.x = this.reward1Title.x;
         this.reward2Title.y = this.reward1Title.y + 19;
         addChild(this.reward2 = new Label("",TextFormatLib.format_0xFFFFFF_12px));
         this.reward2.x = this.reward1.x;
         this.reward2.y = this.reward2Title.y;
         addChild(this.reward3Title = new Label(Globalization.getString("push.03"),TextFormatLib.format_0xFFB932_12px));
         this.reward3Title.x = this.reward1Title.x;
         this.reward3Title.y = this.reward2Title.y + 19;
         addChild(this.reward3 = new Label("",TextFormatLib.format_0xFFFFFF_12px));
         this.reward3.x = this.reward1.x;
         this.reward3.y = this.reward3Title.y;
         this.item1 = new Slot();
         this.item1.x = 150;
         this.item1.y = 320;
         addChild(this.item1);
         this.txt_item_rate1 = new Label("111",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate1.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate1.x = this.item1.x;
         this.txt_item_rate1.y = 366;
         this.txt_item_rate1.width = 50;
         addChild(this.txt_item_rate1);
         this.item2 = new Slot();
         this.item2.x = this.item1.x + 80;
         this.item2.y = this.item1.y;
         addChild(this.item2);
         this.txt_item_rate2 = new Label("222",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate2.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate2.x = this.item2.x;
         this.txt_item_rate2.y = this.txt_item_rate1.y;
         this.txt_item_rate2.width = 50;
         addChild(this.txt_item_rate2);
         this.item3 = new Slot();
         this.item3.x = this.item2.x + 80;
         this.item3.y = this.item1.y;
         addChild(this.item3);
         this.txt_item_rate3 = new Label("333",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate3.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate3.x = this.item3.x;
         this.txt_item_rate3.y = this.txt_item_rate1.y;
         this.txt_item_rate3.width = 50;
         addChild(this.txt_item_rate3);
         this.item4 = new Slot();
         this.item4.x = this.item3.x + 80;
         this.item4.y = this.item1.y;
         addChild(this.item4);
         this.txt_item_rate4 = new Label("333",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate4.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate4.x = this.item4.x;
         this.txt_item_rate4.y = this.txt_item_rate1.y;
         this.txt_item_rate4.width = 50;
         addChild(this.txt_item_rate4);
         var _loc3_:UISkin = UIManager.getUISkin("header");
         _loc3_.x = 30;
         _loc3_.y = 215;
         addChild(_loc3_);
         this.headPos = new Icon();
         this.headPos.setMask(70,70);
         this.headPos.x = 30;
         this.headPos.y = 215;
         addChild(this.headPos);
         this.txt_monsterLV = new Label("",TextFormatLib.format_0xFFB932_11px,[FilterLib.glow_0x272727]);
         this.txt_monsterLV.x = 107;
         this.txt_monsterLV.y = 210;
         this.txt_monsterLV.width = 40;
         addChild(this.txt_monsterLV);
         this.txt_monsterName = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_monsterName.x = 157;
         this.txt_monsterName.y = 210;
         this.txt_monsterName.width = 107;
         addChild(this.txt_monsterName);
         this.txt_monsterDesc = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_monsterDesc.x = 107;
         this.txt_monsterDesc.y = 228;
         this.txt_monsterDesc.multiline = true;
         this.txt_monsterDesc.wordWrap = true;
         this.txt_monsterDesc.width = 270;
         addChild(this.txt_monsterDesc);
         var _loc4_:UISkin = UIManager.getUISkin("line");
         _loc4_.width = 270;
         _loc4_.x = 107;
         _loc4_.y = 263;
         addChild(_loc4_);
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
         addChild(this.unknowIcon = UIManager.getUISkin("TuituUnknowIcon"));
         this.unknowIcon.x = 470;
         this.unknowIcon.y = 73;
         this.unknowIcon.visible = false;
         addChild(this.unknowIcon2 = UIManager.getUISkin("TuituUnknowIcon"));
         this.unknowIcon2.x = this.headPos.x + 15;
         this.unknowIcon2.y = this.headPos.y + 7;
         this.unknowIcon2.visible = false;
         this.my_bj = UIManager.getUISkin("my");
         this.my_bj.x = 5;
         this.my_bj.y = 14;
         addChild(this.my_bj);
         this.enemy_bj = UIManager.getUISkin("enemy");
         this.enemy_bj.x = 547;
         this.enemy_bj.y = 14;
         addChild(this.enemy_bj);
      }
      
      private function createHeroSlot() : void
      {
         var _loc3_:int = 0;
         var _loc4_:IconSlotOfTowerFight = null;
         var _loc1_:int = 1;
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc4_ = new IconSlotOfTowerFight(DragSourceTypeLib.FORMATION_HERO_LAYOUT);
               _loc4_.name = "hero_" + _loc1_;
               _loc4_.x = 34 + (2 - _loc2_) * 51;
               _loc4_.y = 28 + _loc3_ * 51;
               _loc4_.setState(FormationPersonSlotOfTowerFight.STATE_OPEN);
               _loc4_.addEventListener(MouseEvent.CLICK,this.onHeroClick);
               addChild(_loc4_);
               this.heroes.push(_loc4_);
               _loc1_++;
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      protected function onHeroClick(param1:MouseEvent) : void
      {
         var _loc2_:IconSlotOfTowerFight = param1.currentTarget as IconSlotOfTowerFight;
         if(!_loc2_.hasHero)
         {
            return;
         }
         openModule(ModuleName.MODULE_PUSHCOPY_BOSS_INFO,true,_loc2_.heroData.htid);
      }
      
      private function createBossSlot() : void
      {
         var _loc3_:PushTowerBossIcon = null;
         var _loc4_:int = 0;
         var _loc5_:Icon = null;
         this.npcs.length = 0;
         var _loc1_:* = 9;
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc5_ = new PushTowerBossIcon();
               _loc5_.name = "boss_" + _loc1_;
               _loc5_.x = 33 + _loc2_ * 51;
               _loc5_.y = 27 + _loc4_ * 51;
               _loc5_.addEventListener(MouseEvent.ROLL_OVER,this.onRoll);
               addChild(_loc5_);
               this.npcs.push(_loc5_);
               _loc5_.x += 428;
               _loc1_--;
               _loc4_++;
            }
            _loc2_++;
         }
         this.npcs.length;
         for each(_loc3_ in this.npcs)
         {
         }
      }
      
      protected function onRoll(param1:MouseEvent) : void
      {
         var _loc2_:PushTowerBossIcon = param1.currentTarget as PushTowerBossIcon;
         if(_loc2_.htid == 0)
         {
            return;
         }
         _loc2_.buttonMode = true;
      }
   }
}

