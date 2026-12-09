package application.view.cehua
{
   import battleConfig.BattleConfiger;
   import flash.events.Event;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.event.ComboBoxEvent;
   
   public class GroupSelectorUI extends UISprite
   {
      
      private var combox:ComboBox;
      
      public var list:Array;
      
      public var seleCallBack:Function;
      
      public function GroupSelectorUI()
      {
         super();
         this.list = [{"data":1},{"data":0.9},{"data":0.8},{"data":0.7},{"data":0.6},{"data":0.5},{"data":0.4}];
      }
      
      public function show() : void
      {
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.combox = new ComboBox(150,this.list,"data");
         this.addChild(this.combox);
         this.combox.addEventListener(ComboBoxEvent.Item_Selected,this.onComboxChange);
      }
      
      private function onComboxChange(param1:Event) : void
      {
         var _loc2_:Number = Number(this.list[this.combox.selectedIndex].data);
         BattleConfiger.scale = _loc2_;
         if(this.seleCallBack != null)
         {
            this.seleCallBack(uint(this.combox.selectedData));
         }
      }
   }
}

