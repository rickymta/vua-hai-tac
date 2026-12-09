package application.view.components
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class PropertyListSetter extends Sprite
   {
      
      private var _label:Label;
      
      private var _propertyTextName:String;
      
      private var _propertyName:String;
      
      private var _chooseButton:Button;
      
      private var _data:Array;
      
      private var _list:SkillPannel;
      
      private var _rage:RageSkill;
      
      private var _skillList:Array = [1,7];
      
      private var _rageSkillIndex:int = 1;
      
      private var _adt:PropertyADT;
      
      public function PropertyListSetter(param1:String, param2:String, param3:Array, param4:PropertyADT = null)
      {
         super();
         this._data = param3;
         this._propertyTextName = param1;
         this._propertyName = param2;
         var _loc5_:TextFormat = new TextFormat();
         _loc5_.size = 12;
         _loc5_.color = 16777215;
         this._label = new Label(this._propertyTextName,_loc5_);
         this.addChild(this._label);
         this._chooseButton = new Button("选择",_loc5_,100);
         this.addChild(this._chooseButton);
         this._chooseButton.x = 90;
         var _loc6_:uint = this._data.length;
         this._chooseButton.addEventListener(MouseEvent.CLICK,this.onClick);
         this._adt = param4;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(this._propertyName == "rageSkill")
         {
            if(this._skillList)
            {
               if(this._rage)
               {
                  this._rage.dispose();
               }
               this._rage = new RageSkill(this._rageSkillIndex - 1);
            }
            this._rage.closeHander = this.rageClose;
            PopUpCenter.addPopUp("rages" + Math.random() * 100000,this._rage,true,false);
         }
         else
         {
            if(this._skillList)
            {
               if(this._list)
               {
                  this._list.dispose();
               }
               this._list = new SkillPannel(this._skillList.concat());
            }
            this._list.closeHander = this.skillClose;
            PopUpCenter.addPopUp("listss" + Math.random() * 100000,this._list,true,true);
         }
      }
      
      private function rageClose() : void
      {
         this._rageSkillIndex = this._rage.selectIndex + 1;
      }
      
      private function skillClose() : void
      {
         this._skillList = this._list.skillList;
      }
   }
}

