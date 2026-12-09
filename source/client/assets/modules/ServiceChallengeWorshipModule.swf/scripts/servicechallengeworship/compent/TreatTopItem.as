package servicechallengeworship.compent
{
   import game.manager.XmlManager;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import servicechallengeworship.util.ServiceChallengeWorshipUtil;
   import util.Globalization;
   
   public class TreatTopItem extends ItemRender
   {
      
      private var add:Label;
      
      public function TreatTopItem()
      {
         super();
         this.add = addChild(new Label()) as Label;
         this.add.x = 70;
         this.add.y = 0;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var xml:XML = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         xml = XmlManager.worship.worship.(@id == data.type)[0];
         this.add.htmlText = StringUtil.substitute(Globalization.getString("servicechallengeworship.26"),data.name,xml.@name,xml.@color,ServiceChallengeWorshipUtil.addLabelAtTop(null,data.type," ",data.lv));
      }
   }
}

