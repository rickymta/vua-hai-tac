package pushtowerfight.view.formation
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.formation.FormationData;
   import game.data.group.HeroDataUtil;
   import game.manager.ParaEvent;
   import game.manager.UrlManager;
   import game.mvc.module.ModuleName;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   import util.openModule;
   
   public class MonsterInfoPaneOfTowerFight extends UISprite
   {
      
      public static const STARTPK:String = "startPK";
      
      public static const SHOWBOSSINFO:String = "showBossInfo";
      
      public var monsterInfoMC:MonsterInfoMCOfTowerFight;
      
      public var heroes:Array;
      
      private var bosses:Array;
      
      private var bossList:Array;
      
      private var winMc:MovieClip;
      
      private var overFunctionHandler:Object;
      
      public var btn_startPK:Button;
      
      private var rightArea:Sprite;
      
      private var MAX:int = 6;
      
      public function MonsterInfoPaneOfTowerFight()
      {
         var _loc1_:DisplayObject = null;
         super();
         this.isLive = false;
         this.heroes = new Array();
         this.bosses = new Array();
         this.addChild(this.rightArea = new Sprite());
         this.rightArea.x = 0;
         this.monsterInfoMC = new MonsterInfoMCOfTowerFight();
         this.rightArea.addChild(this.monsterInfoMC);
         this.monsterInfoMC.okNotice.visible = false;
         var _loc2_:int = 1;
         while(_loc2_ < 10)
         {
            this.heroes.push(this.monsterInfoMC.getChildByName("hero_" + _loc2_));
            this.bosses.push(this.monsterInfoMC.getChildByName("boss_" + _loc2_));
            _loc2_++;
         }
      }
      
      public function createCurrentFormation() : Array
      {
         var _loc3_:IconSlotOfTowerFight = null;
         var _loc1_:Array = [];
         var _loc2_:uint = 0;
         while(_loc2_ < this.heroes.length)
         {
            _loc3_ = this.heroes[_loc2_] as IconSlotOfTowerFight;
            if(_loc3_.hasHero)
            {
               _loc1_.push(_loc3_.heroData.htid);
            }
            else
            {
               _loc1_.push(0);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function clearImg(param1:String) : void
      {
         var _loc4_:Icon = null;
         var _loc2_:int = this.heroes.length + 1;
         var _loc3_:int = 1;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.monsterInfoMC.getChildByName(param1 + _loc3_) as Icon;
            _loc4_.clear();
            _loc4_.unSetToolTip();
            if(_loc4_.hasEventListener(MouseEvent.CLICK))
            {
               _loc4_.removeEventListener(MouseEvent.CLICK,this.clickBoss_Handler);
            }
            _loc3_++;
         }
      }
      
      private function clickBoss_Handler(param1:MouseEvent) : void
      {
         if(this.bossList == null)
         {
            return;
         }
         var _loc2_:int = Sprite(param1.currentTarget).name.split("_")[1] - 1;
         if(this.bossList[_loc2_] != 0)
         {
            openModule(ModuleName.MODULE_PUSHCOPY_BOSS_INFO,true,int(this.bossList[_loc2_]));
         }
      }
      
      private function clickBoss_Handler2(param1:MouseEvent) : void
      {
         var _loc2_:PushTowerBossIcon = param1.currentTarget as PushTowerBossIcon;
         openModule(ModuleName.MODULE_PUSHCOPY_BOSS_INFO,true,_loc2_.htid);
      }
      
      private function startPK_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(STARTPK));
         this.clearWinNoticeMC();
      }
      
      public function clearWinNoticeMC() : void
      {
         if(!this.winMc)
         {
            return;
         }
         this.winMc.stop();
         this.winMc.parent && this.winMc.parent.removeChild(this.winMc);
         this.winMc = null;
      }
      
      public function setBossData(param1:*) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:SlotTemplete = null;
         this.monsterInfoMC.enemy_name.text = param1.name;
         this.monsterInfoMC.txt_monsterLV.text = "Lv." + param1.level;
         this.monsterInfoMC.txt_monsterName.text = param1.name;
         this.monsterInfoMC.txt_monsterDesc.text = param1.info;
         param1.icon == "" && PopUpCenter.alertWin(Globalization.getString("copy.75"));
         if(param1.showIcon)
         {
            param1.icon != "" && this.monsterInfoMC.headPos.setData(UrlManager.getHeroUrl(param1.icon));
            this.monsterInfoMC.headPos.visible = true;
            this.monsterInfoMC.unknowIcon2.visible = false;
         }
         else
         {
            this.monsterInfoMC.unknowIcon2.visible = true;
            this.monsterInfoMC.headPos.visible = false;
         }
         var _loc2_:Array = param1.itemDrop.split(",");
         this.monsterInfoMC.item1.clearInfo();
         this.monsterInfoMC.item2.clearInfo();
         this.monsterInfoMC.item3.clearInfo();
         this.monsterInfoMC.item4.clearInfo();
         this.monsterInfoMC.txt_item_rate1.text = "";
         this.monsterInfoMC.txt_item_rate2.text = "";
         this.monsterInfoMC.txt_item_rate3.text = "";
         this.monsterInfoMC.txt_item_rate4.text = "";
         var _loc3_:int = 1;
         var _loc4_:int = _loc2_.length + 1;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = int(String(_loc2_[_loc3_ - 1]).split("|")[0]);
            _loc6_ = String(_loc2_[_loc3_ - 1]).split("|")[1];
            if(_loc5_ != 0)
            {
               _loc7_ = new SlotTemplete();
               _loc7_.tempID = _loc5_;
               this.monsterInfoMC["item" + _loc3_].setItem(_loc7_,false,false,false,false);
               this.monsterInfoMC["txt_item_rate" + _loc3_].text = _loc6_;
            }
            _loc3_++;
         }
         this.monsterInfoMC.reward1.text = param1.reward1;
         this.monsterInfoMC.reward2.text = param1.reward2;
         this.monsterInfoMC.reward3.text = param1.reward3;
      }
      
      public function setWinInfo(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc5_:SlotTemplete = null;
         this.monsterInfoMC.txt_exp.text = String(param1.expPrize);
         this.monsterInfoMC.txt_experience.text = String(param1.experencePrize);
         var _loc2_:uint = 1;
         var _loc3_:uint = 0;
         while(_loc3_ < 4)
         {
            this.monsterInfoMC["item" + _loc3_].visible = false;
            _loc3_++;
         }
         for each(_loc4_ in param1.items)
         {
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc4_.tid;
            _loc5_.num = _loc4_.num;
            this.monsterInfoMC["item" + _loc2_].visible = true;
            this.monsterInfoMC["item" + _loc2_].setItem(_loc5_,false,false,false,false);
            _loc2_++;
         }
         this.monsterInfoMC.okNotice.visible = param1.isOk;
      }
      
      public function setNpcBossFormationInfo(param1:Array) : void
      {
         this.setNpcImg(param1);
      }
      
      public function hiddenNpcBossFormationInfo() : void
      {
         this.monsterInfoMC.unknowIcon.visible = true;
      }
      
      public function setNPCHeroFormationInfo(param1:FormationData, param2:Array, param3:Array) : void
      {
      }
      
      public function setBossFormationInfo(param1:Array, param2:String) : void
      {
         this.bossList = param1;
         this.setBossImg(this.bosses,param1);
         this.monsterInfoMC.enemy_fomation.text = param2;
      }
      
      private function setBossImg(param1:Array, param2:Array) : void
      {
         var _loc4_:int = 0;
         this.clearImg("boss_");
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(int(param2[_loc3_]) != 0)
            {
               _loc4_ = int(param2[_loc3_]);
               param1[_loc3_].buttonMode = false;
               if(_loc4_ != 0)
               {
                  param1[_loc3_].buttonMode = true;
                  Icon(param1[_loc3_]).setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_)));
                  param1[_loc3_].addEventListener(MouseEvent.CLICK,this.clickBoss_Handler);
               }
            }
            _loc3_++;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(!(param1.currentTarget as IconSlotOfTowerFight).hasHero)
         {
            return;
         }
         dispatchEvent(new ParaEvent("ViewHero",(param1.currentTarget as IconSlotOfTowerFight).heroData.htid));
      }
      
      private function setNpcImg(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:PushTowerBossIcon = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = int(param1[_loc2_]);
            if(_loc4_ != 0)
            {
               _loc5_ = this.monsterInfoMC.npcs[_loc2_] as PushTowerBossIcon;
               _loc5_.htid = _loc4_;
               _loc5_.scaleX = -1;
               _loc5_.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_)));
               _loc5_.addEventListener(MouseEvent.CLICK,this.clickBoss_Handler2);
            }
            _loc2_++;
         }
      }
   }
}

