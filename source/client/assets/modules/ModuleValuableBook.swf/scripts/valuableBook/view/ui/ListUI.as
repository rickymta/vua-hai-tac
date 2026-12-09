package valuableBook.view.ui
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.valuableBook.ValuableBookManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import valuableBook.proxy.BookProxy;
   
   public class ListUI extends UISprite
   {
      
      private var _listBg:UISkin;
      
      private var _listOverBg:UISkin;
      
      private var _listSelBg:UISkin;
      
      private var _listItem:UISkin;
      
      private var _descText1:Label;
      
      private var _descText2:Label;
      
      private var _finishTag:UISkin;
      
      private var _getPrizeTag:UISkin;
      
      public var funNodeId:int;
      
      public var hasItem:Boolean = false;
      
      public var isFinish:Boolean = false;
      
      public function ListUI()
      {
         super();
         this._listBg = UIManager.getUISkin("descBorder");
         this._listBg.width = 251;
         this._listBg.height = 46;
         this.addChild(this._listBg);
         this._listOverBg = UIManager.getUISkin("focus_general");
         this._listOverBg.width = 251;
         this._listOverBg.height = 46;
         this._listOverBg.visible = false;
         this.addChild(this._listOverBg);
         this._listSelBg = UIManager.getUISkin("selected_general");
         this._listSelBg.setSize(259,54);
         this._listSelBg.x = -4;
         this._listSelBg.y = -4;
         this._listItem = UIManager.getUISkin("bookItem");
         this._listItem.x = 8;
         this._listItem.y = 6;
         this.addChild(this._listItem);
         this._descText1 = new Label("",TextFormatLib.format_0xffc56a_12px,[FilterLib.glow_0x272727]);
         this._descText1.x = 50;
         this._descText1.y = 4;
         this._descText1.selectable = false;
         this.addChild(this._descText1);
         this._descText2 = new Label("",TextFormatLib.format_0xffc56a_12px,[FilterLib.glow_0x272727]);
         this._descText2.x = 50;
         this._descText2.y = 21;
         this._descText1.selectable = false;
         this.addChild(this._descText2);
         this._finishTag = UIManager.getUISkin("bj_2");
         this._finishTag.y = 12;
         this.addChild(this._finishTag);
         this._getPrizeTag = UIManager.getUISkin("bj_3");
         this._getPrizeTag.y = 12;
         this.addChild(this._getPrizeTag);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.listHandler);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.listHandler);
         this.buttonMode = true;
      }
      
      private function listHandler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.MOUSE_OVER:
               this._listOverBg.visible = true;
               break;
            case MouseEvent.MOUSE_OUT:
               this._listOverBg.visible = false;
         }
      }
      
      public function setSelectStatus(param1:Boolean) : void
      {
         if(param1)
         {
            this.addChild(this._listSelBg);
         }
         else
         {
            this._listSelBg.parent && this._listSelBg.parent.removeChild(this._listSelBg);
         }
      }
      
      public function setDescText(param1:String, param2:String, param3:Boolean) : void
      {
         this._descText1.htmlText = ValuableBookManager.transferStr(param1);
         this._descText2.htmlText = ValuableBookManager.transferStr(param2);
         this._finishTag.x = this._descText2.x + this._descText2.width + 2;
         this._getPrizeTag.x = this._descText2.x + this._descText2.width + 2;
         var _loc4_:BookProxy = AppFacade.instance.retrieveProxy(BookProxy.NAME) as BookProxy;
         var _loc5_:Array = _loc4_.openNodeRewardInfo;
         if(_loc5_.indexOf(this.funNodeId) == -1 && param3)
         {
            this._getPrizeTag.visible = true;
            this._finishTag.visible = false;
         }
         else if(_loc5_.indexOf(this.funNodeId) != -1)
         {
            this._getPrizeTag.visible = false;
            this._finishTag.visible = true;
         }
         else
         {
            this._getPrizeTag.visible = false;
            this._finishTag.visible = false;
         }
      }
      
      public function setPrizeTagState(param1:Boolean) : void
      {
         this._getPrizeTag.visible = param1;
         this._finishTag.visible = !param1;
      }
   }
}

