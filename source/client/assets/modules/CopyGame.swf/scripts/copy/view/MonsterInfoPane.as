package copy.view
{
   import copy.view.mc.FormationPersonSlot;
   import copy.view.mc.IconSlot;
   import copy.view.mc.MonsterInfoMC;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.AssetManager;
   import game.manager.UrlManager;
   import game.xmlParsers.copy.Army;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class MonsterInfoPane extends UISprite
   {
      
      public static const STARTPK:String = "startPK";
      
      public static const SHOWBOSSINFO:String = "showBossInfo";
      
      public var monsterInfoMC:MonsterInfoMC;
      
      private var heroes:Array;
      
      private var bosses:Array;
      
      private var bossList:Array;
      
      private var winMc:MovieClip;
      
      private var overFunctionHandler:Object;
      
      private var items:Array;
      
      private var startItemIndex:int = 1;
      
      public function MonsterInfoPane()
      {
         super();
         this.heroes = new Array();
         this.bosses = new Array();
         this.monsterInfoMC = new MonsterInfoMC();
         addChild(this.monsterInfoMC);
         this.monsterInfoMC.okNotice.visible = false;
         this.monsterInfoMC.recruitMark.text = "";
         this.monsterInfoMC.btn_startPK.addEventListener(MouseEvent.CLICK,this.startPK_Handler);
         this.monsterInfoMC.btn_startPK.visible = false;
         this.monsterInfoMC.btn_forcePK.visible = false;
         var _loc1_:int = 1;
         while(_loc1_ < 10)
         {
            this.heroes.push(this.monsterInfoMC.getChildByName("hero_" + _loc1_));
            this.bosses.push(this.monsterInfoMC.getChildByName("boss_" + _loc1_));
            _loc1_++;
         }
         this.monsterInfoMC.leftArrowBtn.addEventListener(MouseEvent.CLICK,this.onLeft);
         this.monsterInfoMC.rightArrowBtn.addEventListener(MouseEvent.CLICK,this.onRight);
      }
      
      protected function onRight(param1:MouseEvent) : void
      {
         if(!this.items || !this.items.length)
         {
            return;
         }
         this.showDropItems(Math.max(1,Math.min(this.items.length - 3,this.startItemIndex + 1)));
      }
      
      protected function onLeft(param1:MouseEvent) : void
      {
         if(!this.items || !this.items.length)
         {
            return;
         }
         this.showDropItems(Math.max(this.startItemIndex - 1,1));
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
            dispatchEvent(new DataEvent(SHOWBOSSINFO,false,false,this.bossList[_loc2_]));
         }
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
      
      public function setBossData(param1:Army) : void
      {
         this.monsterInfoMC.txt_monsterLV.text = "Lv." + param1.level;
         this.monsterInfoMC.txt_monsterName.text = param1.name;
         this.monsterInfoMC.txt_monsterDesc.text = param1.info;
         param1.icon == "" && PopUpCenter.alertWin(Globalization.getString("copy.75"));
         param1.icon != "" && this.monsterInfoMC.headPos.setData(UrlManager.getHeroUrl(param1.icon));
         this.monsterInfoMC.txt_costMobility.text = String(param1.mobilityCost);
         param1.maxNum == 0 && (this.monsterInfoMC.txt_limitNum.text = Globalization.getString("copy.74"));
         param1.maxNum != 0 && (this.monsterInfoMC.txt_limitNum.text = param1.currentNum + "/" + param1.maxNum);
         this.monsterInfoMC.recruitMark.text = param1.heroType();
         this.monsterInfoMC.txt_winCondition.text = param1.vitorCondition;
         if(param1.isEffect)
         {
            this.winMc = this.winMc || AssetManager.getMc("CopyWinConditionMC");
            this.winMc.x = this.monsterInfoMC.txt_winCondition.x - 6;
            this.winMc.y = this.monsterInfoMC.txt_winCondition.y - 6;
            this.winMc.gotoAndPlay(1);
            this.winMc.parent || this.monsterInfoMC.addChild(this.winMc);
         }
         else if(Boolean(this.winMc) && Boolean(this.winMc.parent))
         {
            this.clearWinNoticeMC();
         }
         this.monsterInfoMC.txt_exp.text = param1.getEXPPrize().toString();
         this.monsterInfoMC.txt_experience.text = param1.getExperencePrize().toString();
         this.items = param1.getDropItems();
         this.monsterInfoMC.leftArrowBtn.visible = this.monsterInfoMC.rightArrowBtn.visible = true;
         if(this.items.length <= 4)
         {
            this.monsterInfoMC.leftArrowBtn.visible = this.monsterInfoMC.rightArrowBtn.visible = false;
         }
         this.showDropItems(1);
      }
      
      private function showDropItems(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:SlotTemplete = null;
         this.monsterInfoMC.item1.clearInfo();
         this.monsterInfoMC.item2.clearInfo();
         this.monsterInfoMC.item3.clearInfo();
         this.monsterInfoMC.item4.clearInfo();
         this.monsterInfoMC.txt_item_rate1.text = "";
         this.monsterInfoMC.txt_item_rate2.text = "";
         this.monsterInfoMC.txt_item_rate3.text = "";
         this.monsterInfoMC.txt_item_rate4.text = "";
         this.startItemIndex = param1;
         var _loc2_:int = param1;
         var _loc3_:int = this.items.length + 1;
         var _loc4_:int = 1;
         while(_loc2_ < _loc3_ && _loc4_ < 5)
         {
            _loc5_ = int(String(this.items[_loc2_ - 1]).split("|")[0]);
            _loc6_ = String(this.items[_loc2_ - 1]).split("|")[1];
            if(_loc5_ != 0)
            {
               _loc7_ = new SlotTemplete();
               _loc7_.tempID = _loc5_;
               this.monsterInfoMC["item" + _loc4_].setItem(_loc7_,false,false,false,false);
               this.monsterInfoMC["txt_item_rate" + _loc4_].text = _loc6_;
               _loc4_++;
            }
            _loc2_++;
         }
         this.monsterInfoMC.rightArrowBtn.visible = Math.max(1,this.items.length - 3) != this.startItemIndex;
         this.monsterInfoMC.leftArrowBtn.visible = this.startItemIndex != 1;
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
      
      public function setHeroFormationInfo(param1:FormationData) : void
      {
         this.setHeroImg(this.heroes,param1.heroList,param1.openPositionLv,param1.openSort,param1.level);
         this.monsterInfoMC.my_fomation.text = param1.name;
      }
      
      public function setNPCHeroFormationInfo(param1:FormationData, param2:Array, param3:Array) : void
      {
         this.setHeroImg(this.heroes,param1.heroList,[],param3,param1.level,param2);
         this.monsterInfoMC.my_fomation.text = param1.name;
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
      
      private function setHeroImg(param1:Array, param2:Array, param3:Array, param4:Array, param5:int, param6:Array = null) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:HeroDetailData = null;
         var _loc11_:Boolean = false;
         var _loc7_:int = 0;
         while(_loc7_ < param2.length)
         {
            IconSlot(param1[_loc7_]).clearInfo();
            _loc8_ = param4.indexOf(_loc7_.toString());
            if(int(param2[_loc7_]) == 0)
            {
               if(_loc8_ == -1)
               {
                  IconSlot(param1[_loc7_]).setState(FormationPersonSlot.STATE_UNUSE);
               }
               else if(param3[_loc8_] > param5)
               {
                  IconSlot(param1[_loc7_]).setState(FormationPersonSlot.STATE_UNUSE);
               }
               else
               {
                  IconSlot(param1[_loc7_]).setState(FormationPersonSlot.STATE_OPEN);
                  IconSlot(param1[_loc7_]).addEventListener("updateHeroFormation",this.updateHeroHandler);
               }
            }
            else
            {
               _loc9_ = int(param2[_loc7_]);
               param1[_loc7_].buttonMode = true;
               if(Boolean(param6) && param6.indexOf(_loc7_) != -1)
               {
                  _loc10_ = new HeroDetailData(null);
                  _loc10_.htid = _loc9_;
                  _loc10_.name = HeroDataUtil.indexHeroNameBytid(_loc9_);
                  IconSlot(param1[_loc7_]).setItem(_loc10_,false,false);
               }
               else
               {
                  IconSlot(param1[_loc7_]).setState(FormationPersonSlot.STATE_OPEN);
                  _loc11_ = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step4));
                  IconSlot(param1[_loc7_]).setItem(MainData.getInstance().groupData.getHeroDataByHeroID(_loc9_),_loc11_,_loc11_);
                  IconSlot(param1[_loc7_]).addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
                  IconSlot(param1[_loc7_]).addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
                  IconSlot(param1[_loc7_]).addEventListener("updateHeroFormation",this.updateHeroHandler);
               }
            }
            _loc7_++;
         }
      }
      
      private function updateHeroHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.heroes.indexOf(param1.currentTarget);
         var _loc3_:int = param1.data.split("_")[1] - 1;
         dispatchEvent(new DataEvent("updateHeroFormation",false,false,_loc3_ + "_" + _loc2_));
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
   }
}

