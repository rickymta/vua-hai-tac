package ServiceChallengeGuildWorship.view
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CrossGuildTreatTopItem extends ItemRender
   {
      
      private var explainText:Label;
      
      public function CrossGuildTreatTopItem()
      {
         super();
         this.explainText = new Label();
         this.explainText.x = 70;
         this.addChild(this.explainText);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var xml:XML = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         xml = XmlManager.groupWorship.groupWorship.(@id == data.type)[0];
         this.explainText.htmlText = StringUtil.substitute(Globalization.getString("servicechallengeworship.26"),data.name,xml.@name,xml.@color,this.addLabelAtTop(null,data.type," ",data.lv));
      }
      
      public function addLabelAtTop(param1:XML, param2:int, param3:String, param4:int) : String
      {
         var arr:Array = null;
         var arr2:Array = null;
         var vvv:* = undefined;
         var goodsArr:Array = null;
         var it:IBasicInterface = null;
         var color:uint = 0;
         var itemColor:String = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         var level:int = param4;
         xml = XmlManager.groupWorship.groupWorship.(@id == type)[0];
         arr = [];
         if(xml.@addBellyBase.toString() != "" && int(xml.@addBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.14"),this.addBelly(int(xml.@addBellyBase.toString()),level)));
         }
         if(xml.@addPrestige.toString() != "" && int(xml.@addPrestige.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.15"),int(xml.@addPrestige.toString())));
         }
         if(xml.@addExperience.toString() != "" && int(xml.@addExperience.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.16"),this.addExperience(int(xml.@addExperience.toString()),level)));
         }
         if(xml.@addExecution.toString() != "" && int(xml.@addExecution.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.17"),int(xml.@addExecution.toString())));
         }
         if(xml.@addGoods.toString() != "")
         {
            arr2 = xml.@addGoods.toString().split(",");
            for each(vvv in arr2)
            {
               goodsArr = vvv.toString().split("|");
               it = goodsArr.length == 2 ? ItemManager.getInstance().getItemTemplate(goodsArr[0]) : null;
               color = 0;
               itemColor = null;
               if(it != null)
               {
                  color = uint(ItemQualityInfo.getQualityColor(it.quality));
                  itemColor = MessageReceive.parseColor(color);
               }
               arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.18"),it.name,itemColor,goodsArr[1]));
            }
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      private function addBelly(param1:int, param2:int = 0) : int
      {
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         if(param2 == 0)
         {
            param2 = int(_loc3_.level);
         }
         return param1 * param2;
      }
      
      private function costBelly(param1:int) : int
      {
         return param1;
      }
      
      private function addExperience(param1:int, param2:int = 0) : int
      {
         if(param2 == 0)
         {
            param2 = int(MainData.getInstance().groupData.roleModle.level);
         }
         return param1 * param2;
      }
   }
}

