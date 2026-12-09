package copyHookOn.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.ParaEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copyOnHook.CopyOnHookManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.copyList.CopySimpleList;
   import mmo.ui.control.copyList.CopySimpleListItem;
   
   public class CopyNavigate extends Sprite
   {
      
      private var _copyNameBtn:Button;
      
      private var _preBtn:Button;
      
      private var _nextBtn:Button;
      
      private var _curCopyId:int;
      
      public var copyListSelect:CopySimpleList;
      
      public var copyChangeFun:Function;
      
      public function CopyNavigate()
      {
         super();
         this._preBtn = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this._preBtn.y = 3;
         this.addChild(this._preBtn);
         this._preBtn.visible = false;
         this._copyNameBtn = new Button("",TextFormatLib.format_0xFFB932_12px,118,UIManager.getMultiUISkin("button_big"));
         this._copyNameBtn.x = 27;
         this.addChild(this._copyNameBtn);
         this._nextBtn = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this._nextBtn.x = 148;
         this._nextBtn.y = 3;
         this.addChild(this._nextBtn);
         this._nextBtn.visible = false;
         this.copyListSelect = new CopySimpleList(true);
         this.copyListSelect.x = 28;
         this.copyListSelect.y = -155;
         this.addChild(this.copyListSelect);
         this.copyListSelect.visible = false;
         this.addEventListener(CopySimpleListItem.ENTER_COPY_BYLIST,this.onSelectCopyHandler);
         this.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
      }
      
      private function onSelectCopyHandler(param1:ParaEvent) : void
      {
         this._curCopyId = int(param1.para);
         this.setCopyData(this._curCopyId);
         this.copyChangeFun && this.copyChangeFun(this._curCopyId);
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var copyChain:XML;
         var btn:Button = null;
         var preCopyId:int = 0;
         var nextCopyId:int = 0;
         var event:MouseEvent = param1;
         btn = event.target as Button;
         if(!btn)
         {
            return;
         }
         copyChain = XmlManager.getXml("copy_chain").children().(@id == _curCopyId)[0];
         preCopyId = int(copyChain.@prevCopy);
         nextCopyId = int(copyChain.@nextCopy);
         switch(btn)
         {
            case this._preBtn:
               this._curCopyId = preCopyId;
               this.setCopyData(this._curCopyId);
               this.copyChangeFun && this.copyChangeFun(this._curCopyId);
               break;
            case this._nextBtn:
               this._curCopyId = nextCopyId;
               this.setCopyData(this._curCopyId);
               this.copyChangeFun && this.copyChangeFun(this._curCopyId);
               break;
            case this._copyNameBtn:
               this.copyListSelect.changeCopy(this._curCopyId);
               this.copyListSelect.visible = true;
               event.stopImmediatePropagation();
         }
      }
      
      public function setCopyData(param1:int) : void
      {
         var copyChain:XML = null;
         var preCopyId:int = 0;
         var nextCopyId:int = 0;
         var autoCopyArr:Array = null;
         var canEnterCopyArr:Array = null;
         var curCopy:Copy = null;
         var copyId:int = param1;
         this._curCopyId = copyId;
         copyChain = XmlManager.getXml("copy_chain").children().(@id == _curCopyId)[0];
         preCopyId = int(copyChain.@prevCopy);
         nextCopyId = int(copyChain.@nextCopy);
         autoCopyArr = CopyOnHookManager.instance.autoCopyArr;
         canEnterCopyArr = MainData.getInstance().copyData.getCanEnterCopyIDs();
         this._preBtn.visible = autoCopyArr.indexOf(preCopyId) != -1 && canEnterCopyArr.indexOf(preCopyId) != -1 ? true : false;
         this._nextBtn.visible = autoCopyArr.indexOf(nextCopyId) != -1 && canEnterCopyArr.indexOf(nextCopyId) != -1 ? true : false;
         curCopy = CopyManager.getCopy(copyId);
         this._copyNameBtn.text = curCopy.name;
      }
   }
}

