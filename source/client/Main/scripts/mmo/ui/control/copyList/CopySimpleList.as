package mmo.ui.control.copyList
{
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.list.List;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class CopySimpleList extends Sprite
   {
      
      private var msgListSc:ScrollPane;
      
      private var list:List;
      
      private var visibleLength:Number;
      
      private var listBg:UISkin;
      
      private var _normalCopyIds:Array;
      
      public function CopySimpleList(param1:Boolean = false, param2:int = -1, param3:Boolean = true)
      {
         var disenbleId:int;
         var dic:Dictionary;
         var j:int;
         var currentIndex:int;
         var arr:Array = null;
         var cur:int = 0;
         var ww:int = 0;
         var hh:int = 0;
         var xml:XML = null;
         var disenableCurrent:Boolean = param1;
         var _disenbleId:int = param2;
         var hideHeadTow:Boolean = param3;
         this._normalCopyIds = [];
         super();
         disenbleId = -1;
         if(disenableCurrent)
         {
            disenbleId = _disenbleId;
         }
         dic = new Dictionary();
         arr = [];
         j = 0;
         currentIndex = 0;
         for each(cur in MainData.getInstance().copyData.canEnterCopyIDs)
         {
            if(!dic[cur])
            {
               xml = XmlManager.copyConf.copy.(@id == cur)[0];
               if(!(hideHeadTow && (cur == 1 || cur == 2)))
               {
                  if(int(xml.@type) != 1)
                  {
                     arr.push({
                        "id":cur,
                        "name":xml.@name,
                        "disenbleId":disenbleId
                     });
                     this._normalCopyIds.push(cur);
                     dic[cur] = true;
                     j++;
                     if(disenbleId == cur)
                     {
                        currentIndex = j;
                     }
                  }
               }
            }
         }
         this.visibleLength = Math.min(6,j);
         addChild(this.listBg = UIManager.getUISkin("pane_bg_black"));
         ww = 120;
         hh = 25 * this.visibleLength;
         addChild(this.msgListSc = new ScrollPane(ww,hh));
         this.listBg.x = -5;
         this.listBg.y = -5;
         this.listBg.setSize(ww + 10,hh + 10);
         this.msgListSc.addToPane(this.list = new List(ww - 20,25,new ClassFactory(CopySimpleListItem)));
         this.list.addItems(arr);
         if(disenableCurrent && j > 6)
         {
            this.msgListSc.nowUpdateUI();
            this.msgListSc.scrollTo(currentIndex / j);
         }
      }
      
      public function changeCopy(param1:int) : void
      {
         var _loc2_:int = this._normalCopyIds.indexOf(param1);
         this.list.selectedIndex = _loc2_;
         this.msgListSc.scrollTo(_loc2_ / (this._normalCopyIds.length - 1));
      }
      
      public function lessThanFullHeight() : int
      {
         return 25 * (6 - this.visibleLength);
      }
   }
}

