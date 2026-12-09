package game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.skill.SkillInfoADT;
   import game.modules.user.view.PageIndexer;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   
   public class PageOfBox extends UISprite
   {
      
      private var container:UIBox;
      
      public var pageFixPotion:Point;
      
      public var pageIndex:PageIndexer;
      
      protected var containerList:Vector.<SkillInfoADT>;
      
      protected var skillItems:Vector.<SkillItemOfLearnPage>;
      
      protected var maxNum:int = 14;
      
      protected var totalPage:int;
      
      protected var currentPage:int;
      
      public var callBack:Function;
      
      public function PageOfBox(param1:Point = null)
      {
         super();
         this.containerList = new Vector.<SkillInfoADT>();
         this.pageFixPotion = param1;
         this.addUI();
         this.refreshUI();
      }
      
      public function resetPageInfo() : void
      {
         this.currentPage = 1;
         this.totalPage = Math.ceil(this.containerList.length / this.maxNum);
         this.refreshPageInfo();
      }
      
      private function refreshPageInfo() : void
      {
         this.pageIndex.pageInfo.text = this.currentPage + "/" + this.totalPage;
         if(this.totalPage == 1)
         {
            this.pageIndex.leftButton.enabled = false;
            this.pageIndex.rightButton.enabled = false;
            return;
         }
         if(this.currentPage == 1)
         {
            this.pageIndex.leftButton.enabled = false;
            this.pageIndex.rightButton.enabled = true;
         }
         else if(this.currentPage == this.totalPage)
         {
            this.pageIndex.leftButton.enabled = true;
            this.pageIndex.rightButton.enabled = false;
         }
         else
         {
            this.pageIndex.leftButton.enabled = true;
            this.pageIndex.rightButton.enabled = true;
         }
      }
      
      public function refreshPageItem() : void
      {
         this.removeAllContainerChildren();
         var _loc1_:Vector.<SkillItemOfLearnPage> = this.skillItems.slice((this.currentPage - 1) * 14,this.currentPage * 14);
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.container.addChild(_loc1_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function refreshAllItemWithoutChangePage(param1:Vector.<SkillInfoADT>, param2:int = 0) : void
      {
         var _loc5_:SkillItemOfLearnPage = null;
         this.containerList = param1;
         this.skillItems = new Vector.<SkillItemOfLearnPage>();
         var _loc3_:int = int(this.containerList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SkillItemOfLearnPage();
            _loc5_.skillName.text = this.containerList[_loc4_].name.substring(0,4);
            _loc5_.skill.tid = this.containerList[_loc4_].id;
            _loc5_.skill.selectedChangeCallBack = this.onSelectChange;
            if(param2 == 0)
            {
               if(!MainData.getInstance().groupData.roleModle.hasLearnSkill(this.containerList[_loc4_].id))
               {
                  _loc5_.bimapGray = false;
               }
            }
            this.skillItems.push(_loc5_);
            _loc4_++;
         }
         this.refreshPageInfo();
         this.refreshPageItem();
      }
      
      public function addAllItem(param1:Vector.<SkillInfoADT>, param2:int = 0) : void
      {
         var _loc5_:SkillItemOfLearnPage = null;
         this.containerList = param1;
         this.skillItems = new Vector.<SkillItemOfLearnPage>();
         var _loc3_:int = int(this.containerList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SkillItemOfLearnPage();
            _loc5_.skillName.text = this.containerList[_loc4_].name.substring(0,4);
            _loc5_.skill.tid = this.containerList[_loc4_].id;
            _loc5_.skill.selectedChangeCallBack = this.onSelectChange;
            if(param2 == 0)
            {
               if(!MainData.getInstance().groupData.roleModle.hasLearnSkill(this.containerList[_loc4_].id))
               {
                  _loc5_.bimapGray = false;
               }
            }
            this.skillItems.push(_loc5_);
            _loc4_++;
         }
         this.resetPageInfo();
         this.refreshPageItem();
      }
      
      private function onSelectChange(param1:SkillButton) : void
      {
         if(this.callBack != null)
         {
            this.callBack(param1);
         }
      }
      
      public function addChildToContainer(param1:DisplayObject) : DisplayObject
      {
         if(!this.container.contains(param1))
         {
            this.containerList.push(param1 as SkillInfoADT);
            if(this.containerList.length <= this.maxNum)
            {
               this.container.addChild(param1);
            }
         }
         return param1;
      }
      
      public function removeChildFromContainer(param1:DisplayObject) : DisplayObject
      {
         if(this.container.contains(param1))
         {
            this.removeFromList(param1);
            this.container.removeChild(param1);
         }
         return param1;
      }
      
      public function refreshUI() : void
      {
         this.pageIndex.x = 180;
         this.pageIndex.y = 180;
      }
      
      public function removeAllContainerChildren() : void
      {
         var _loc1_:uint = uint(this.container.numChildren);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.container.removeChildAt(0);
            _loc2_++;
         }
         this.containerList.length = 0;
      }
      
      protected function removeFromList(param1:DisplayObject) : void
      {
         var _loc2_:int = this.containerList.indexOf(param1 as SkillInfoADT);
         if(_loc2_ >= 0)
         {
            this.containerList.splice(_loc2_,1);
         }
      }
      
      private function addUI() : void
      {
         this.container = new UIBox();
         this.addChild(this.container);
         this.container.rowSpace = 18;
         this.container.styleToLine(7);
         this.container.y = -3;
         this.pageIndex = new PageIndexer();
         this.addChild(this.pageIndex);
         this.pageIndex.leftCallBack = this.leftPage;
         this.pageIndex.rightCallBack = this.rightPage;
      }
      
      private function leftPage() : void
      {
         var _loc1_:int = this.currentPage - 1;
         if(!this.pageIndex.rightButton.enabled)
         {
            this.pageIndex.rightButton.enabled = true;
         }
         if(_loc1_ <= 0)
         {
            this.currentPage = 1;
            _loc1_ = 1;
         }
         if(_loc1_ != this.currentPage)
         {
            if(_loc1_ == 1 && !this.pageIndex.leftButton.enabled)
            {
               this.pageIndex.leftButton.enabled = false;
            }
            this.currentPage = _loc1_;
            this.refreshPageInfo();
            this.refreshPageItem();
         }
      }
      
      private function rightPage() : void
      {
         var _loc1_:int = this.currentPage + 1;
         if(!this.pageIndex.leftButton.enabled)
         {
            this.pageIndex.leftButton.enabled = true;
         }
         if(_loc1_ > this.totalPage)
         {
            _loc1_ = this.totalPage;
            this.currentPage = this.totalPage;
         }
         if(_loc1_ != this.currentPage)
         {
            if(_loc1_ == this.totalPage && !this.pageIndex.rightButton.enabled)
            {
               this.pageIndex.rightButton.enabled = false;
            }
            this.currentPage = _loc1_;
            this.refreshPageInfo();
            this.refreshPageItem();
         }
      }
      
      private function removeUI() : void
      {
      }
      
      override public function dispose() : void
      {
         this.callBack = null;
         this.containerList.length = 0;
         this.container && this.container.dispose();
         super.dispose();
      }
      
      public function get containerChildrenList() : Vector.<SkillInfoADT>
      {
         return this.containerList;
      }
   }
}

