package team.ui
{
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.window.PopUpWindow;
   import team.events.CopyLegionEvent;
   import util.Globalization;
   
   public class AbstractTeamChooserWindow extends PopUpWindow
   {
      
      public var copyLCui:CopyLegionChooseUI;
      
      public const SHOW_CTRL_COPY_COUNT:uint = 6;
      
      public function AbstractTeamChooserWindow(param1:int = 100, param2:int = 100, param3:UISkin = null)
      {
         var _loc4_:CtrlCopy = null;
         super(this.uiWidth,this.uiHeight,param3);
         this.title = Globalization.getString("teamModule.31");
         this.copyLCui = new CopyLegionChooseUI();
         this.copyLCui.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         for each(_loc4_ in this.copyLCui.ctrlCopies)
         {
            _loc4_.ico.addEventListener(MouseEvent.CLICK,this.onClick);
         }
         addChild(this.copyLCui);
         isLive = false;
         this.alpha = 0;
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function get uiWidth() : int
      {
         return 680;
      }
      
      public function get uiHeight() : int
      {
         return 465;
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this.copyLCui.pageNav.currentPage));
      }
      
      public function setPageNavPageCount(param1:uint) : void
      {
         var _loc2_:int = param1 / this.SHOW_CTRL_COPY_COUNT;
         this.copyLCui.pageNav.totalPage = param1 % this.SHOW_CTRL_COPY_COUNT == 0 ? uint(_loc2_) : uint(_loc2_ + 1);
      }
      
      public function hideAll() : void
      {
         var _loc1_:CtrlCopy = null;
         for each(_loc1_ in this.copyLCui.ctrlCopies)
         {
            _loc1_.visible = false;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlCopy = (param1.target as Icon).parent as CtrlCopy;
         dispatchEvent(new CopyLegionEvent(CopyLegionEvent.ENTER_ROOM,_loc2_.roomId));
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
         this.resetUI();
      }
      
      private function resetUI() : void
      {
         this.hideAll();
         this.copyLCui.pageNav.visible = false;
      }
      
      public function setCopyList(param1:Array, param2:uint) : void
      {
         throw new Error("this method must be override!");
      }
   }
}

