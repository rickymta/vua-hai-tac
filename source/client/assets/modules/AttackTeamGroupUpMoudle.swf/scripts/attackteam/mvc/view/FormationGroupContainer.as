package attackteam.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class FormationGroupContainer extends UISprite implements IDropable
   {
      
      public static const space:int = 2;
      
      private var formationSlots:Vector.<FormationPersonSlot>;
      
      private var container:UISprite;
      
      private var bgSkin:UISkin;
      
      private var _width:int = 0;
      
      private var _height:int = 0;
      
      private var formatArr:Array = [0,0,0,0,0,0,0,0,0];
      
      public var mc_zhandouli:UISprite;
      
      public var lifeNum:Label;
      
      public var attackNum:Label;
      
      public var killNum:Label;
      
      public var magicNum:Label;
      
      public var nextLifeNum:Label;
      
      public var nextAttackNum:Label;
      
      public var nextKillNum:Label;
      
      public var nextMagicNum:Label;
      
      public var TeamNumFormat:int;
      
      public var formate_hero:String = "FORMATION_HERO_LAYOUT";
      
      public function FormationGroupContainer()
      {
         super();
         this.bgSkin = UIManager.getUISkin("formation_bg");
         this.bgSkin.setSize(263,464);
         addChild(this.bgSkin);
         this.formationSlots = new Vector.<FormationPersonSlot>();
         this.container = new UISprite();
         this.container.x = 11;
         this.container.y = 4;
         addChild(this.container);
         this.initSlot();
         this.setUI();
      }
      
      private function initSlot() : void
      {
         var _loc2_:int = 0;
         var _loc3_:FormationPersonSlot = null;
         var _loc1_:* = 2;
         while(_loc1_ >= 0)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = new FormationPersonSlot(this.formate_hero);
               _loc3_.addEventListener("addFormatHero",this.addHero_Handler);
               _loc3_.addEventListener("updateHeroFormation",this.updateHeroFormationHandler);
               _loc3_.name = this.formationSlots.length.toString();
               _loc3_.x = _loc1_ * (_loc3_.width + 7);
               _loc3_.y = _loc2_ * (_loc3_.width + 7);
               this.container.addChild(_loc3_);
               this.formationSlots.push(_loc3_);
               _loc2_++;
            }
            _loc1_--;
         }
      }
      
      public function setUI() : void
      {
         var _loc6_:UISkin = null;
         var _loc22_:DisplayObject = null;
         var _loc23_:String = null;
         var _loc24_:UISkin = null;
         var _loc1_:UISkin = UIManager.getUISkin("split_line2");
         _loc1_.x = 5;
         _loc1_.y = 255;
         _loc1_.width = 247;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.25"),TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 25;
         _loc2_.y = 263;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.26"),TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 25;
         _loc3_.y = 283;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.27"),TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 25;
         _loc4_.y = 303;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.28"),TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 25;
         _loc5_.y = 323;
         addChild(_loc5_);
         _loc6_ = UIManager.getUISkin("text_bg_12");
         _loc6_.x = 35;
         _loc6_.y = 343;
         addChild(_loc6_);
         this.mc_zhandouli = new UISprite();
         this.mc_zhandouli.x = 85;
         this.mc_zhandouli.y = 350;
         addChild(this.mc_zhandouli);
         var _loc7_:int = int(MainData.getInstance().groupData.allHeroesfightingCapacity);
         var _loc8_:String = _loc7_.toString();
         while(this.mc_zhandouli.numChildren)
         {
            _loc22_ = this.mc_zhandouli.removeChildAt(0);
         }
         if(_loc8_ == "0")
         {
            return;
         }
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc23_ = _loc8_.charAt(_loc9_);
            _loc24_ = UIManager.getUISkin("num_" + _loc23_);
            _loc24_.x = 8 + _loc9_ * 13;
            this.mc_zhandouli.addChild(_loc24_);
            _loc9_++;
         }
         var _loc10_:XML = XmlManager.boatBattle.children()[0];
         var _loc11_:int = int(_loc7_ * _loc10_.@hpA / _loc10_.@hpB);
         var _loc12_:int = int(_loc7_ * _loc10_.@attA / _loc10_.@attB);
         var _loc13_:int = int(_loc7_ * _loc10_.@defA / _loc10_.@defB);
         var _loc14_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.29"),TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         _loc14_.x = 105;
         _loc14_.y = 367;
         addChild(_loc14_);
         _loc6_ = UIManager.getUISkin("select_mask");
         _loc6_.setSize(250,70);
         _loc6_.x = 10;
         _loc6_.y = 390;
         addChild(_loc6_);
         var _loc15_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.30"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc15_.x = 18;
         _loc15_.y = 390;
         addChild(_loc15_);
         this.lifeNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.lifeNum.x = 81;
         this.lifeNum.y = 390;
         addChild(this.lifeNum);
         this.lifeNum.text = String(_loc11_);
         var _loc16_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.31"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc16_.x = 18;
         _loc16_.y = 407;
         addChild(_loc16_);
         this.attackNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.attackNum.x = 81;
         this.attackNum.y = 407;
         addChild(this.attackNum);
         this.attackNum.text = String(_loc12_);
         var _loc17_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.32"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc17_.x = 18;
         _loc17_.y = 424;
         addChild(_loc17_);
         this.killNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.killNum.x = 81;
         this.killNum.y = 424;
         addChild(this.killNum);
         this.killNum.text = String(_loc12_);
         var _loc18_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.33"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc18_.x = 18;
         _loc18_.y = 441;
         addChild(_loc18_);
         this.magicNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.magicNum.x = 81;
         this.magicNum.y = 441;
         addChild(this.magicNum);
         this.magicNum.text = String(_loc12_);
         var _loc19_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.34"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc19_.x = 148;
         _loc19_.y = 407;
         addChild(_loc19_);
         this.nextAttackNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.nextAttackNum.x = 204;
         this.nextAttackNum.y = 407;
         addChild(this.nextAttackNum);
         this.nextAttackNum.text = String(_loc13_);
         var _loc20_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.35"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc20_.x = 148;
         _loc20_.y = 424;
         addChild(_loc20_);
         this.nextKillNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.nextKillNum.x = 204;
         this.nextKillNum.y = 424;
         addChild(this.nextKillNum);
         this.nextKillNum.text = String(_loc13_);
         var _loc21_:Label = new Label(Globalization.getString("AttackTeamGroupUpMoudle.36"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc21_.x = 148;
         _loc21_.y = 441;
         addChild(_loc21_);
         this.nextMagicNum = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727]);
         this.nextMagicNum.x = 204;
         this.nextMagicNum.y = 441;
         addChild(this.nextMagicNum);
         this.nextMagicNum.text = String(_loc13_);
      }
      
      private function updateHeroFormationHandler(param1:DataEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         param1.stopImmediatePropagation();
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget);
         var _loc3_:int = this.formatArr.indexOf(int(param1.data));
         if(_loc3_ != -1)
         {
            _loc4_ = int(this.formatArr[_loc3_]);
            _loc5_ = int(this.formatArr[_loc2_]);
            this.formatArr[_loc2_] = _loc4_;
            this.formatArr[_loc3_] = _loc5_;
         }
         this.setFormatData(this.formatArr,this.TeamNumFormat);
      }
      
      private function addHero_Handler(param1:BaseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget);
         var _loc3_:int = this.formatArr.indexOf(int(param1.data[0]));
         if(param1.data[1] == this.TeamNumFormat)
         {
            if(_loc3_ != -1)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.37"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(this.chechHeroNum(this.formatArr) >= 5)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.38"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            this.formatArr[_loc2_] = int(param1.data[0]);
            this.formationSlots[_loc2_].setItem(MainData.getInstance().tavernData.getHeroInfo(int(param1.data[0])),true,true,true);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("AttackTeamGroupUpMoudle.39"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      public function chechHeroNum(param1:Array) : int
      {
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] != 0)
            {
               _loc2_.push(param1[_loc3_]);
            }
            _loc3_++;
         }
         return _loc2_.length;
      }
      
      public function setFormatData(param1:Array, param2:int) : void
      {
         this.TeamNumFormat = param2;
         this.formatArr = param1 == null || param1.length == 0 ? this.formatArr : param1;
         this.formationSlots.forEach(this.resetFormationSlot);
         var _loc3_:int = 0;
         while(_loc3_ < 9)
         {
            if(Boolean(param1) && param1[_loc3_] != 0)
            {
               this.formationSlots[_loc3_].setItem(MainData.getInstance().tavernData.getHeroInfo(int(param1[_loc3_])),true,true,true);
            }
            this.formationSlots[_loc3_].setState(FormationPersonSlot.STATE_OPEN);
            _loc3_++;
         }
      }
      
      public function setDragState() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.formationSlots.length)
         {
            this.formationSlots[_loc1_].setDraging();
            _loc1_++;
         }
      }
      
      private function resetFormationSlot(param1:FormationPersonSlot, param2:int, param3:Vector.<FormationPersonSlot>) : void
      {
         param1.clearInfo();
         param1.setState(FormationPersonSlot.STATE_UNUSE);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

