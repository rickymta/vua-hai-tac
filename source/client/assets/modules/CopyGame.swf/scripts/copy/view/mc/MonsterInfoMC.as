package copy.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.drag.DragSourceTypeLib;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class MonsterInfoMC extends Sprite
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
      
      public var myFormation:Sprite;
      
      public var enemyFormation:Sprite;
      
      public var info_bg:UISkin;
      
      public var prize_bg:UISkin;
      
      public var prize_title_bg:UISkin;
      
      public var btn_forcePK:Button;
      
      public var btn_startPK:Button;
      
      public var label_winPrize:Label;
      
      public var label_exp:Label;
      
      public var label_experience:Label;
      
      public var txt_exp:Label;
      
      public var txt_experience:Label;
      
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
      
      public var leftArrowBtn:Button;
      
      public var rightArrowBtn:Button;
      
      public function MonsterInfoMC()
      {
         super();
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
         this.my_fomation_bg = UIManager.getUISkin("title_bg_2");
         this.my_fomation_bg.x = 184;
         this.my_fomation_bg.y = 153;
         this.my_fomation_bg.setSize(59,26);
         addChild(this.my_fomation_bg);
         this.enemy_fomation_bg = UIManager.getUISkin("title_bg_2");
         this.enemy_fomation_bg.scaleX = -1;
         this.enemy_fomation_bg.x = 412;
         this.enemy_fomation_bg.y = 153;
         this.enemy_fomation_bg.setSize(59,26);
         addChild(this.enemy_fomation_bg);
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
         this.prize_title_bg = UIManager.getUISkin("title_bg_2");
         this.prize_title_bg.setSize(74,26);
         this.prize_title_bg.x = -6;
         this.prize_title_bg.y = 295;
         addChild(this.prize_title_bg);
         this.btn_forcePK = new Button(Globalization.getString("copy.9"),TextFormatLib.format_0xFFB932_12px,69);
         this.btn_forcePK.x = 505;
         this.btn_forcePK.y = 298;
         this.btn_forcePK.width = 69;
         this.btn_forcePK.height = 23;
         addChild(this.btn_forcePK);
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
         this.label_winPrize = new Label(Globalization.getString("copy.10"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.label_winPrize.x = 3;
         this.label_winPrize.y = 298;
         this.label_winPrize.width = 50;
         addChild(this.label_winPrize);
         var _loc2_:UISkin = UIManager.getUISkin("label_money");
         _loc2_.setSize(145,20);
         _loc2_.x = 20;
         _loc2_.y = 327;
         addChild(_loc2_);
         this.label_exp = new Label(Globalization.getString("copy.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_exp.x = 20;
         this.label_exp.y = 328;
         this.label_exp.width = 26;
         addChild(this.label_exp);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_11px);
         this.txt_exp.x = 61;
         this.txt_exp.y = 329;
         this.txt_exp.width = 105;
         addChild(this.txt_exp);
         var _loc3_:UISkin = UIManager.getUISkin("label_money");
         _loc3_.setSize(145,20);
         _loc3_.x = 20;
         _loc3_.y = 360;
         addChild(_loc3_);
         this.label_experience = new Label(Globalization.getString("copy.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_experience.x = 20;
         this.label_experience.y = 361;
         this.label_experience.width = 26;
         addChild(this.label_experience);
         this.txt_experience = new Label("",TextFormatLib.format_0xFFFFFF_11px);
         this.txt_experience.x = 61;
         this.txt_experience.y = 362;
         this.txt_experience.width = 105;
         addChild(this.txt_experience);
         this.item1 = new Slot();
         this.item1.x = 208;
         this.item1.y = 315;
         addChild(this.item1);
         this.txt_item_rate1 = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate1.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate1.x = this.item1.x;
         this.txt_item_rate1.y = 366;
         this.txt_item_rate1.width = 50;
         addChild(this.txt_item_rate1);
         this.item2 = new Slot();
         this.item2.x = this.item1.x + 62;
         this.item2.y = 314;
         addChild(this.item2);
         this.txt_item_rate2 = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate2.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate2.x = this.item2.x;
         this.txt_item_rate2.y = 366;
         this.txt_item_rate2.width = 50;
         addChild(this.txt_item_rate2);
         this.item3 = new Slot();
         this.item3.x = this.item2.x + 62;
         this.item3.y = 315;
         addChild(this.item3);
         this.txt_item_rate3 = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate3.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate3.x = this.item3.x;
         this.txt_item_rate3.y = 366;
         this.txt_item_rate3.width = 50;
         addChild(this.txt_item_rate3);
         this.item4 = new Slot();
         this.item4.x = this.item3.x + 62;
         this.item4.y = 315;
         addChild(this.item4);
         this.txt_item_rate4 = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_item_rate4.autoSize = TextFieldAutoSize.CENTER;
         this.txt_item_rate4.x = this.item4.x;
         this.txt_item_rate4.y = 366;
         this.txt_item_rate4.width = 50;
         addChild(this.txt_item_rate4);
         addChild(this.leftArrowBtn = new Button(Globalization.getString(""),null,14,UIManager.getMultiUISkin("prizeLeftArrow")));
         this.leftArrowBtn.x = 182;
         this.leftArrowBtn.y = 315;
         addChild(this.rightArrowBtn = new Button(Globalization.getString(""),null,14,UIManager.getMultiUISkin("prizeRightArrow")));
         this.rightArrowBtn.x = 458;
         this.rightArrowBtn.y = 315;
         var _loc4_:UISkin = UIManager.getUISkin("header");
         _loc4_.x = 30;
         _loc4_.y = 215;
         addChild(_loc4_);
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
         this.recruitMark = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.recruitMark.x = 267;
         this.recruitMark.y = 210;
         addChild(this.recruitMark);
         this.txt_monsterDesc = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_monsterDesc.x = 107;
         this.txt_monsterDesc.y = 228;
         this.txt_monsterDesc.multiline = true;
         this.txt_monsterDesc.wordWrap = true;
         this.txt_monsterDesc.width = 270;
         addChild(this.txt_monsterDesc);
         var _loc5_:UISkin = UIManager.getUISkin("line");
         _loc5_.width = 270;
         _loc5_.x = 107;
         _loc5_.y = 263;
         addChild(_loc5_);
         this.label_winCondition = new Label(Globalization.getString("copy.13"),TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.label_winCondition.x = 103;
         this.label_winCondition.y = 267;
         this.label_winCondition.width = 59;
         addChild(this.label_winCondition);
         this.txt_winCondition = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_winCondition.x = 187;
         this.txt_winCondition.y = 267;
         addChild(this.txt_winCondition);
         this.label_costMobility = new Label(Globalization.getString("copy.14"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_costMobility.x = 501;
         this.label_costMobility.y = 221;
         this.label_costMobility.width = 72;
         addChild(this.label_costMobility);
         this.txt_costMobility = new Label("",TextFormatLib.format_0x00FF00_11px,[FilterLib.glow_0x272727]);
         this.txt_costMobility.x = 568;
         this.txt_costMobility.y = 221;
         this.txt_costMobility.width = 22;
         addChild(this.txt_costMobility);
         this.label_limitNum = new Label(Globalization.getString("copy.15"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_limitNum.x = 500;
         this.label_limitNum.y = 246;
         this.label_limitNum.width = 61;
         addChild(this.label_limitNum);
         this.txt_limitNum = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_limitNum.x = 562;
         this.txt_limitNum.y = 246;
         addChild(this.txt_limitNum);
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
      }
      
      private function createHeroSlot() : void
      {
         var _loc3_:int = 0;
         var _loc4_:IconSlot = null;
         var _loc1_:int = 1;
         var _loc2_:* = 2;
         while(_loc2_ >= 0)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc4_ = new IconSlot(DragSourceTypeLib.FORMATION_HERO_LAYOUT);
               _loc4_.name = "hero_" + _loc1_;
               _loc4_.x = 34 + _loc2_ * 51;
               _loc4_.y = 28 + _loc3_ * 51;
               addChild(_loc4_);
               _loc1_++;
               _loc3_++;
            }
            _loc2_--;
         }
      }
      
      private function createBossSlot() : void
      {
         var _loc3_:* = 0;
         var _loc4_:Icon = null;
         var _loc1_:* = 9;
         var _loc2_:* = 2;
         while(_loc2_ >= 0)
         {
            _loc3_ = 2;
            while(_loc3_ >= 0)
            {
               _loc4_ = new Icon();
               _loc4_.name = "boss_" + _loc1_;
               _loc4_.x = 33 + _loc2_ * 51;
               _loc4_.y = 27 + _loc3_ * 51;
               addChild(_loc4_);
               _loc4_.scaleX = -1;
               _loc4_.x += 428;
               _loc1_--;
               _loc3_--;
            }
            _loc2_--;
         }
      }
   }
}

