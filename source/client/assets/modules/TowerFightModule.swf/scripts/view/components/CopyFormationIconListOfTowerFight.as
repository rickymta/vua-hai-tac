package view.components
{
   import flash.display.Bitmap;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   import view.mc.FormationIconMCOfTowerFight;
   
   public class CopyFormationIconListOfTowerFight extends UISprite
   {
      
      private var iconMC:FormationIconMCOfTowerFight;
      
      private var rowMaxChildrenNumber:int = 4;
      
      private var lineMaxChildrenNumber:int = 2;
      
      private var selectedIcon:Bitmap;
      
      private var _selectedFormationID:int = -1;
      
      private var _cur_formation:int;
      
      private var _isNPCFormation:Boolean;
      
      private var _formations:Array;
      
      private var _npcCanUsePos:Array;
      
      public function CopyFormationIconListOfTowerFight(param1:int = 150, param2:int = 320)
      {
         super();
         this.iconMC = new FormationIconMCOfTowerFight();
         addChild(this.iconMC);
         this.selectedIcon = new Bitmap(UIManager.getUISkin("selected_bj").bitmapData.clone());
         this.iconMC.iconList.rowMaxChildrenNumber = this.rowMaxChildrenNumber;
         this.iconMC.iconList.lineMaxChildrenNumber = this.lineMaxChildrenNumber;
         this.iconMC.useFormationBtn.addEventListener(MouseEvent.CLICK,this.useFormation_Handler);
         this.iconMC.increaseLvBtn.addEventListener(MouseEvent.CLICK,this.upFormationLevel_Handler);
         this.iconMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.updateFormationList(this._formations);
      }
      
      public function set upgrade(param1:Boolean) : void
      {
         this.iconMC.increaseLvBtn.enabled = param1;
         this.iconMC.increaseLvBtn.visible = param1;
      }
      
      private function upFormationLevel_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent("upFormationGrade",false,false,this.selectedFormationID.toString()));
      }
      
      private function useFormation_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent("useFormation",false,false,this.selectedFormationID.toString()));
      }
      
      public function get selectedFormationID() : int
      {
         return this._selectedFormationID;
      }
      
      public function setData(param1:Array, param2:int) : void
      {
         this._isNPCFormation = false;
         this._formations = param1;
         this._cur_formation = param2;
         this._selectedFormationID = param2;
         var _loc3_:int = Math.ceil(this._formations.length / (this.rowMaxChildrenNumber * this.lineMaxChildrenNumber));
         this.iconMC.btn_page.init(1,_loc3_);
         if(_loc3_ == 1)
         {
            this.iconMC.btn_page.visible = false;
         }
         else
         {
            this.iconMC.btn_page.visible = true;
         }
         this.updateFormationList(this._formations);
         this.iconMC.useFormationBtn.visible = false;
         this.showNeedExperence(MainData.getInstance().ownFormationsData.getFormationDataByID(this.selectedFormationID));
      }
      
      private function updateFormationList(param1:Array) : void
      {
         var _loc6_:FormationData = null;
         var _loc7_:FormtionIconOfTowerFight = null;
         var _loc8_:int = 0;
         var _loc9_:UISprite = null;
         var _loc10_:UISkin = null;
         this.iconMC.iconList.clearAllChild(this.iconMC.iconList);
         var _loc2_:int = 0;
         var _loc3_:uint = (this.iconMC.btn_page.currentPage - 1) * (this.rowMaxChildrenNumber * this.lineMaxChildrenNumber);
         var _loc4_:int = this.iconMC.btn_page.currentPage * (this.rowMaxChildrenNumber * this.lineMaxChildrenNumber);
         this.iconMC.iconList.clearAllChild(this.iconMC.iconList);
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_] != null)
            {
               _loc6_ = this._isNPCFormation ? param1[_loc3_].formation : param1[_loc3_];
               _loc2_++;
               _loc7_ = new FormtionIconOfTowerFight();
               _loc8_ = this._isNPCFormation ? int(param1[_loc3_].squadID) : int(_loc6_.formationID);
               if(this._isNPCFormation)
               {
                  _loc7_.setIconData(this._npcCanUsePos,_loc6_);
               }
               else
               {
                  _loc7_.setIconData(_loc6_.getSortsbyCurrentLv(),_loc6_);
               }
               this.setIcon(_loc7_,_loc8_,_loc6_.name);
            }
            _loc3_++;
         }
         if(this._isNPCFormation)
         {
            this.iconMC.nextOpen_txt.visible = false;
            this.iconMC.increaseLvBtn.visible = false;
            return;
         }
         var _loc5_:int = int(FormationManager.getNextFormationOpenLvByFormationNum(_loc3_));
         if(_loc5_ == 0)
         {
            this.iconMC.nextOpen_txt.visible = false;
         }
         else
         {
            this.iconMC.nextOpen_txt.visible = true;
            this.iconMC.nextOpen_txt.text = StringUtil.substitute(Globalization.getString("formation.15"),_loc5_);
         }
         if(this.iconMC.btn_page.currentPage == this.iconMC.btn_page.totalPage)
         {
            _loc9_ = new UISprite();
            _loc10_ = UIManager.getUISkin("unKnow_formation");
            _loc10_.x = 4;
            _loc10_.y = 4;
            _loc9_.addChild(_loc10_);
            this.iconMC.iconList.addChild(_loc9_);
         }
      }
      
      public function setNPCData(param1:Array, param2:int, param3:Array) : void
      {
         this._isNPCFormation = true;
         this._npcCanUsePos = param3;
         this._cur_formation = param2;
         this._selectedFormationID = param2;
         this._formations = param1;
         var _loc4_:int = Math.ceil(this._formations.length / (this.rowMaxChildrenNumber * this.lineMaxChildrenNumber));
         this.iconMC.btn_page.init(1,_loc4_);
         this.updateFormationList(param1);
         this.iconMC.useFormationBtn.visible = false;
      }
      
      private function setIcon(param1:UISprite, param2:int = 0, param3:String = "") : void
      {
         if(param2 != 0)
         {
            param1.name = param2.toString();
            param1.buttonMode = true;
            param1.addEventListener(MouseEvent.CLICK,this.clickHandler);
         }
         this.iconMC.iconList.addChild(param1);
         if(this.selectedFormationID == param2)
         {
            this.setSelectFormationFilter(param2);
         }
         if(this._cur_formation == param2)
         {
            this.addCurFormationIcon(param2);
         }
      }
      
      private function addCurFormationIcon(param1:int) : void
      {
         if(this.selectedIcon.parent)
         {
            this.selectedIcon.parent.removeChild(this.selectedIcon);
         }
         var _loc2_:UISprite = this.iconMC.iconList.getChildByName(param1.toString()) as UISprite;
         _loc2_ && _loc2_.addChild(this.selectedIcon);
      }
      
      private function setSelectFormationFilter(param1:int) : void
      {
         var _loc2_:FormtionIconOfTowerFight = this.iconMC.iconList.getChildByName(this.selectedFormationID.toString()) as FormtionIconOfTowerFight;
         var _loc3_:FormtionIconOfTowerFight = this.iconMC.iconList.getChildByName(param1.toString()) as FormtionIconOfTowerFight;
         _loc2_ && (_loc2_.selected = false);
         _loc3_ && (_loc3_.selected = true);
      }
      
      public function setCurFormation(param1:int) : void
      {
         if(this.iconMC.iconList.numChildren == 0)
         {
            return;
         }
         this.setSelectFormationFilter(param1);
         this.addCurFormationIcon(param1);
         this._cur_formation = param1;
         this._selectedFormationID = param1;
         this.iconMC.useFormationBtn.visible = false;
         !this._isNPCFormation && this.showNeedExperence(MainData.getInstance().ownFormationsData.getFormationDataByID(this.selectedFormationID));
      }
      
      public function updateExperence() : void
      {
         var _loc1_:FormationData = null;
         if(this.selectedFormationID > 0)
         {
            _loc1_ = MainData.getInstance().ownFormationsData.getFormationDataByID(this.selectedFormationID);
            this.showNeedExperence(_loc1_);
            FormtionIconOfTowerFight(this.iconMC.iconList.getChildByName(this.selectedFormationID.toString())).setIconData(_loc1_.getSortsbyCurrentLv(),_loc1_);
         }
      }
      
      private function showNeedExperence(param1:FormationData) : void
      {
         var _loc2_:int = int(FormationManager.getFormationCostByID(param1.upGradeTableID).getNeedExperenceByFormationLv(param1.level + 1));
         var _loc3_:int = int(FormationManager.getFormationCostByID(param1.upGradeTableID).getNeedUserLevelByFormationLv(param1.level + 1));
         if(_loc2_ > 0)
         {
            this.iconMC.noticeTxt.visible = true;
            this.iconMC.increaseLvBtn.enabled && (this.iconMC.increaseLvBtn.visible = true);
            this.iconMC.noticeTxt.text = StringUtil.substitute(Globalization.getString("formation.16"),param1.level + 1,_loc3_,_loc2_);
         }
         else
         {
            this.iconMC.noticeTxt.visible = false;
            this.iconMC.increaseLvBtn.visible = false;
         }
      }
      
      public function closeShow() : void
      {
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.currentTarget.name);
         this.setSelectFormationFilter(_loc2_);
         this._selectedFormationID = _loc2_;
         dispatchEvent(new DataEvent("selectedFormationChange",false,false,this._selectedFormationID.toString()));
         if(this._selectedFormationID == this._cur_formation)
         {
            this.iconMC.useFormationBtn.visible = false;
         }
         else
         {
            this.iconMC.useFormationBtn.visible = true;
         }
         if(this._isNPCFormation)
         {
            return;
         }
         this.showNeedExperence(MainData.getInstance().ownFormationsData.getFormationDataByID(this.selectedFormationID));
      }
   }
}

