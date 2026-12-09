package game.modules.user.view.soulTransfer
{
   import game.manager.UIManager;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class PageOfFreeTransfer extends UISprite
   {
      
      public var indexer:PageIndexerOfLinerTransfer;
      
      public var mainBack:UISkin;
      
      public var hero_soul_transfer_free_back11:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back12:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back13:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back14:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back21:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back22:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back23:ListItemOfFreeTransfer;
      
      public var hero_soul_transfer_free_back24:ListItemOfFreeTransfer;
      
      private var uiList:Vector.<ListItemOfFreeTransfer>;
      
      private var dataList:Vector.<HeroSoulTransferConfigData>;
      
      private var NUM_TOTAL_ITEM_EACH_PAGE:uint = 8;
      
      public function PageOfFreeTransfer()
      {
         super();
         this.addUI();
      }
      
      public function refresh(param1:Vector.<HeroSoulTransferConfigData>) : void
      {
         this.dataList = param1;
         this.indexer.refreshPageInfo(Math.ceil(this.dataList.length / this.NUM_TOTAL_ITEM_EACH_PAGE),1);
         this.refeshCurrentUIList();
      }
      
      private function refeshCurrentUIList() : void
      {
         var _loc3_:ListItemOfFreeTransfer = null;
         var _loc1_:uint = 0;
         var _loc2_:int = (this.indexer.currentPage - 1) * this.NUM_TOTAL_ITEM_EACH_PAGE;
         while(_loc2_ < this.indexer.currentPage * this.NUM_TOTAL_ITEM_EACH_PAGE)
         {
            _loc3_ = this.uiList[_loc1_];
            if(_loc2_ < this.dataList.length)
            {
               _loc3_.refresh(this.dataList[_loc2_]);
               if(!_loc3_.visible)
               {
                  _loc3_.visible = true;
               }
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc1_++;
            _loc2_++;
         }
      }
      
      private function addUI() : void
      {
         this.mainBack = UIManager.getUISkin("hero_soul_transfer_line_main_back");
         this.mainBack.x = 9;
         this.mainBack.y = 71;
         this.addChild(this.mainBack);
         this.uiList = new Vector.<ListItemOfFreeTransfer>();
         this.hero_soul_transfer_free_back11 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back11.x = 44;
         this.hero_soul_transfer_free_back11.y = 85;
         this.addChild(this.hero_soul_transfer_free_back11);
         this.hero_soul_transfer_free_back12 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back12.x = 207;
         this.hero_soul_transfer_free_back12.y = 85;
         this.addChild(this.hero_soul_transfer_free_back12);
         this.hero_soul_transfer_free_back13 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back13.x = 371;
         this.hero_soul_transfer_free_back13.y = 85;
         this.addChild(this.hero_soul_transfer_free_back13);
         this.hero_soul_transfer_free_back14 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back14.x = 536;
         this.hero_soul_transfer_free_back14.y = 85;
         this.addChild(this.hero_soul_transfer_free_back14);
         this.hero_soul_transfer_free_back21 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back21.x = 44;
         this.hero_soul_transfer_free_back21.y = 266;
         this.addChild(this.hero_soul_transfer_free_back21);
         this.hero_soul_transfer_free_back22 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back22.x = 207;
         this.hero_soul_transfer_free_back22.y = 266;
         this.addChild(this.hero_soul_transfer_free_back22);
         this.hero_soul_transfer_free_back23 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back23.x = 371;
         this.hero_soul_transfer_free_back23.y = 266;
         this.addChild(this.hero_soul_transfer_free_back23);
         this.hero_soul_transfer_free_back24 = new ListItemOfFreeTransfer();
         this.hero_soul_transfer_free_back24.x = 536;
         this.hero_soul_transfer_free_back24.y = 266;
         this.addChild(this.hero_soul_transfer_free_back24);
         this.uiList.push(this.hero_soul_transfer_free_back11);
         this.uiList.push(this.hero_soul_transfer_free_back12);
         this.uiList.push(this.hero_soul_transfer_free_back13);
         this.uiList.push(this.hero_soul_transfer_free_back14);
         this.uiList.push(this.hero_soul_transfer_free_back21);
         this.uiList.push(this.hero_soul_transfer_free_back22);
         this.uiList.push(this.hero_soul_transfer_free_back23);
         this.uiList.push(this.hero_soul_transfer_free_back24);
         this.indexer = new PageIndexerOfLinerTransfer();
         this.addChild(this.indexer);
         this.indexer.refreshPageInfo(1,1);
         this.indexer.leftClickCallBack = this.onLeftButtonClick;
         this.indexer.rightClickCallBack = this.onRightButtonClick;
      }
      
      private function removeUI() : void
      {
      }
      
      private function onLeftButtonClick() : void
      {
         this.refeshCurrentUIList();
      }
      
      private function onRightButtonClick() : void
      {
         this.refeshCurrentUIList();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.uiList = null;
         this.dataList = null;
      }
   }
}

