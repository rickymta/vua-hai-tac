package application.view.battleInfo.HeroPropertyPanel.property
{
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import model.PlayerListModel;
   import model.PlayerModel;
   import util.ChineseString;
   import util.Globalization;
   
   public class ArmyInfoWinInnerControler
   {
      
      private var _ui:ArmyInfoWindow;
      
      private var _selected:ImageSelectAbleButton;
      
      private var armyList:Array;
      
      private var currentPageIndex:int;
      
      private var maxPageIndex:int;
      
      public function ArmyInfoWinInnerControler()
      {
         super();
      }
      
      public function dispose() : void
      {
         this._selected = null;
         this.armyList = [];
      }
      
      public function get ui() : ArmyInfoWindow
      {
         return this._ui;
      }
      
      public function set ui(param1:ArmyInfoWindow) : void
      {
         this._ui = param1;
         this._ui.title = Globalization.getString("battle.53");
         if(this._ui.teamid == 2)
         {
            this.armyList = PlayerListModel.instance.teamBList;
         }
         else
         {
            this.armyList = PlayerListModel.instance.teamAList;
         }
         var _loc2_:int = 2;
         if(this.armyList)
         {
            _loc2_ = int(this.armyList.length);
         }
         if(_loc2_ > 5)
         {
            _loc2_ = 5;
         }
         var _loc3_:int = 1;
         while(_loc3_ <= 5)
         {
            if(Boolean(this.armyList) && Boolean(this.armyList[_loc3_ - 1]))
            {
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).tid = this.armyList[_loc3_ - 1];
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).reset();
               (this.ui["img" + _loc3_] as ImageSelectAbleButton).visible = false;
            }
            _loc3_++;
         }
         if(Boolean(this.armyList) && this.armyList.length <= 5)
         {
            this.ui.leftBtn.enabled = false;
            this.ui.rightBtn.enabled = false;
         }
         else
         {
            this.currentPageIndex = 0;
            this.maxPageIndex = Math.floor(this.armyList.length / 5);
            this.ui.leftBtn.enabled = false;
            this.ui.leftBtn.addEventListener(MouseEvent.CLICK,this.onLeftBtnClick);
            this.ui.rightBtn.addEventListener(MouseEvent.CLICK,this.onRightBtnClick);
         }
         this._selected = this.ui["img1"] as ImageSelectAbleButton;
         (this.ui["img1"] as ImageSelectAbleButton).selected = true;
         this.refreshInfo(this._selected.tid);
      }
      
      private function getURL(param1:uint) : String
      {
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc2_.modelid);
            return UrlManager.getHeroUrl(_loc3_);
         }
         throw new Error("::bug id : 2012-3-16 21:46:11");
      }
      
      private function refreshInfo(param1:uint) : void
      {
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         if(_loc2_)
         {
            this._ui.nameOfHero.text = _loc2_.name;
            this._ui.level.text = "Lv." + _loc2_.level;
            if(_loc2_.currentHP >= 0)
            {
               this._ui.hp.updateProgressByVal(_loc2_.currentHP,_loc2_.maxHP);
            }
            else
            {
               this._ui.hp.updateProgressByVal(0,_loc2_.maxHP);
            }
            if(_loc2_.maxHP >= 1000000)
            {
               this._ui.hp.valueInfo.text = ChineseString.desNum(_loc2_.currentHP,0) + "/" + ChineseString.desNum(_loc2_.maxHP,0);
            }
            else
            {
               this._ui.hp.valueInfo.text = _loc2_.currentHP + "/" + _loc2_.maxHP;
            }
            this._ui.rage.updateProgressByVal(_loc2_.currentAngryPoint,_loc2_.maxAngryPoint);
            this._ui.simpleSkill.text = Globalization.getString("trainHero.18") + ":" + SkillAndBuffXMLManager.indexSkillName(uint(_loc2_.attackSkill));
            this._ui.rageSkill.text = Globalization.getString("trainHero.19") + ":" + SkillAndBuffXMLManager.indexSkillName(uint(_loc2_.rageSkill));
         }
      }
      
      private function onSelectCallBack(param1:ImageSelectAbleButton) : void
      {
         if(this._selected == null)
         {
            this._selected = param1;
            this.refreshInfo(this._selected.tid);
         }
         else if(this._selected != param1)
         {
            this._selected.selected = false;
            this._selected = param1;
            this._selected.selected = true;
            this.refreshInfo(this._selected.tid);
         }
         else
         {
            this._selected.selected = true;
         }
      }
      
      private function onLeftBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         --this.currentPageIndex;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
      }
      
      private function onRightBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ++this.currentPageIndex;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
      }
      
      private function refreshCurrentPageButton() : void
      {
         if(this.currentPageIndex < 0)
         {
            this.currentPageIndex = 0;
         }
         if(this.currentPageIndex >= this.maxPageIndex)
         {
            this.currentPageIndex = this.maxPageIndex;
         }
         if(this.currentPageIndex == 0)
         {
            if(this.ui.leftBtn.enabled)
            {
               this.ui.leftBtn.enabled = false;
            }
         }
         else if(!this.ui.leftBtn.enabled)
         {
            this.ui.leftBtn.enabled = true;
         }
         if(this.currentPageIndex >= this.maxPageIndex)
         {
            this.currentPageIndex = this.maxPageIndex;
            this.ui.rightBtn.enabled = false;
         }
         else if(!this.ui.rightBtn.enabled)
         {
            this.ui.rightBtn.enabled = true;
         }
      }
      
      private function refreshCurrentPageItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 1;
         while(_loc1_ <= 5)
         {
            _loc2_ = this.currentPageIndex * 5 + _loc1_ - 1;
            if(Boolean(this.armyList) && Boolean(this.armyList[_loc2_]))
            {
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).imageURLgetter = this.getURL;
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).tid = this.armyList[_loc2_];
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).selectedChangeCallBack = this.onSelectCallBack;
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).visible = true;
            }
            else
            {
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).reset();
               (this.ui["img" + _loc1_] as ImageSelectAbleButton).visible = false;
            }
            _loc1_++;
         }
      }
   }
}

