package game.modules.user.view.soulTransfer
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   internal class PageIndexerOfLinerTransfer extends UISprite
   {
      
      private static const MIN:uint = 1;
      
      public var leftButton:Button;
      
      public var rightButton:Button;
      
      public var pageInfoSkin:UISkin;
      
      public var pageInfoLabel:Label;
      
      public var leftClickCallBack:Function;
      
      public var rightClickCallBack:Function;
      
      protected var _totalPage:uint;
      
      protected var _currentPage:int;
      
      public function PageIndexerOfLinerTransfer()
      {
         super();
         this.addUI();
      }
      
      public function refreshPageInfo(param1:uint, param2:int) : void
      {
         this._totalPage = param1;
         this._currentPage = param2;
         if(this._currentPage - 1 > this._totalPage)
         {
            throw new Error("PageIndexerOfLinerTransfer::current >total  ::bug id : 2012-8-8 11:41:56");
         }
         this.refreshUIState();
      }
      
      public function refreshUIState() : void
      {
         if(this._currentPage >= this._totalPage)
         {
            this._currentPage = this._totalPage;
            this.rightButton.enabled = false;
            if(!this.leftButton.enabled)
            {
               this.leftButton.enabled = true;
            }
         }
         if(this._currentPage <= MIN)
         {
            this._currentPage = MIN;
            this.leftButton.enabled = false;
            if(!this.rightButton.enabled && this._currentPage < this._totalPage)
            {
               this.rightButton.enabled = true;
            }
         }
         if(this._totalPage == 0)
         {
            this.pageInfoLabel.text = "1/1";
         }
         else
         {
            this.pageInfoLabel.text = this._currentPage + "/" + this._totalPage;
         }
      }
      
      private function addUI() : void
      {
         this.leftButton = new Button("",null,120,UIManager.getMultiUISkin("btn_left_soultansfer"));
         this.leftButton.x = 13;
         this.leftButton.y = 234;
         this.leftButton.width = 16;
         this.leftButton.height = 62;
         this.addChild(this.leftButton);
         this.rightButton = new Button("",null,120,UIManager.getMultiUISkin("btn_right_soultansfer"));
         this.rightButton.x = 687;
         this.rightButton.y = 234;
         this.rightButton.width = 16;
         this.rightButton.height = 62;
         this.addChild(this.rightButton);
         this.leftButton.addEventListener(MouseEvent.CLICK,this.onLeftClick);
         this.rightButton.addEventListener(MouseEvent.CLICK,this.onRightClick);
         this.pageInfoSkin = UIManager.getUISkin("descBorder");
         this.pageInfoSkin.x = 323;
         this.pageInfoSkin.y = 457;
         this.pageInfoSkin.width = 52;
         this.pageInfoSkin.height = 20;
         this.addChild(this.pageInfoSkin);
         this.pageInfoLabel = new Label("1/1",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.pageInfoLabel.x = 338;
         this.pageInfoLabel.y = 458;
         this.addChild(this.pageInfoLabel);
      }
      
      private function removeUI() : void
      {
      }
      
      protected function onRightClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         ++this._currentPage;
         if(!this.leftButton.enabled && this._currentPage > MIN)
         {
            this.leftButton.enabled = true;
         }
         this.refreshUIState();
         if(this.rightClickCallBack != null)
         {
            this.rightClickCallBack();
         }
      }
      
      protected function onLeftClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         --this._currentPage;
         if(!this.rightButton.enabled && this._currentPage < this._totalPage)
         {
            this.rightButton.enabled = true;
         }
         this.refreshUIState();
         if(this.leftClickCallBack != null)
         {
            this.leftClickCallBack();
         }
      }
      
      public function get currentPage() : int
      {
         return this._currentPage;
      }
      
      public function set currentPage(param1:int) : void
      {
         this._currentPage = param1;
      }
      
      public function get totalPage() : uint
      {
         return this._totalPage;
      }
   }
}

