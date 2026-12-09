package game.modules.user.view.preciouseInherite
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class PageIndexerOfPreciouseInherit extends UISprite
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
      
      private var leftButtionSkinName:String = "button_left";
      
      private var rightButtonSkinName:String = "button_right";
      
      private var labelSkinName:String = "descBorder";
      
      public function PageIndexerOfPreciouseInherit(param1:String = null, param2:String = null, param3:String = null)
      {
         super();
         if(param1 != null && param1 != "")
         {
            this.leftButtionSkinName = param1;
         }
         if(param2 != null && param2 != "")
         {
            this.rightButtonSkinName = param2;
         }
         if(param3 != null && param3 != "")
         {
            this.labelSkinName = param3;
         }
         this.addUI();
      }
      
      public function refreshPageInfo(param1:uint, param2:int) : void
      {
         this._totalPage = param1;
         this._currentPage = param2;
         if(this._currentPage > this._totalPage)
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
         this.pageInfoLabel.text = this._currentPage + "/" + this._totalPage;
         this.pageInfoLabel.x = this.pageInfoSkin.x + (this.pageInfoSkin.width - this.pageInfoLabel.width) / 2;
         this.pageInfoLabel.y = this.pageInfoSkin.y + (this.pageInfoSkin.height - this.pageInfoLabel.height) / 2;
      }
      
      private function addUI() : void
      {
         this.leftButton = new Button("",null,23,UIManager.getMultiUISkin(this.leftButtionSkinName));
         this.addChild(this.leftButton);
         this.rightButton = new Button("",null,23,UIManager.getMultiUISkin(this.rightButtonSkinName));
         this.addChild(this.rightButton);
         this.leftButton.addEventListener(MouseEvent.CLICK,this.onLeftClick);
         this.rightButton.addEventListener(MouseEvent.CLICK,this.onRightClick);
         this.pageInfoSkin = UIManager.getUISkin(this.labelSkinName);
         this.pageInfoSkin.width = 47;
         this.addChild(this.pageInfoSkin);
         this.pageInfoLabel = new Label("1/1",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(this.pageInfoLabel);
         this.pageInfoSkin.x = this.leftButton.width + 3;
         this.rightButton.x = this.pageInfoSkin.x + this.pageInfoSkin.width + 3;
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
      
      public function get totalPage() : uint
      {
         return this._totalPage;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.pageInfoSkin = null;
      }
   }
}

