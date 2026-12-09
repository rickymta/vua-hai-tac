package train.compent
{
   import flash.utils.Dictionary;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RandomBossTooltip extends UISprite
   {
      
      public var awardLabel:Label;
      
      private var awardLabelTag:Label;
      
      public function RandomBossTooltip(param1:int, param2:String, param3:Array)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         var _loc4_:UISkin = addChild(UIManager.getUISkin("info_bg")) as UISkin;
         _loc4_.setSize(224,166);
         var _loc5_:Label = addChild(new Label(StringUtil.substitute("Lv.{0} {1}",param1,param2),TextFormatLib.format_0x00FF00_12px)) as Label;
         _loc5_.x = 10;
         _loc5_.y = 10;
         _loc4_ = addChild(UIManager.getUISkin("line2")) as UISkin;
         _loc4_.setSize(100,2);
         _loc4_.x = _loc5_.x;
         _loc4_.y = _loc5_.y + 25;
         addChild(this.awardLabelTag = new Label(Globalization.getString("randomBoss.6"),TextFormatLib.format_0xffb932_12px));
         this.awardLabelTag.x = _loc5_.x;
         this.awardLabelTag.y = _loc4_.y + 10;
         addChild(this.awardLabel = new Label("",TextFormatLib.format_0x178BF6_12px));
         this.awardLabel.x = this.awardLabelTag.x;
         this.awardLabel.y = this.awardLabelTag.y + 20;
         this.awardLabel.width = 200;
         this.awardLabel.wordWrap = true;
         this.awardLabel.text = this.getAwardStrById(param1,param3);
         var _loc6_:Label = new Label(Globalization.getString("randomBoss.7"),TextFormatLib.format_0xffb932_12px);
         _loc6_.x = _loc5_.x;
         _loc6_.y = this.awardLabel.y + this.awardLabel.height;
         this.addChild(_loc6_);
         var _loc7_:Label = new Label("",TextFormatLib.format_0x178BF6_12px);
         _loc7_.x = _loc6_.x;
         _loc7_.y = _loc6_.y + 20;
         _loc7_.width = 200;
         _loc7_.wordWrap = true;
         this.addChild(_loc7_);
         var _loc8_:XML = XmlManager.getXml("randomboss").children()[0];
         var _loc9_:Array = _loc8_.@failreward.split("|");
         _loc7_.text = this.getAwardStrById(param1,_loc9_);
      }
      
      private function getAwardStrById(param1:int, param2:Array) : String
      {
         var id:int = 0;
         var txtArr:Array = null;
         var xml:XML = null;
         var dic:Dictionary = null;
         var one:String = null;
         var oneKey1:* = undefined;
         var arr:Array = null;
         var oneKey:int = 0;
         var oneValue:int = 0;
         var it:IBasicInterface = null;
         var level:int = param1;
         var awardIds:Array = param2;
         var data:Object = {};
         data.belly = 0;
         data.experience = 0;
         data.prestige = 0;
         data.energystone = 0;
         data.elementsstone = 0;
         data.starbagan = 0;
         data.gold = 0;
         data.item = [];
         for each(id in awardIds)
         {
            xml = XmlManager.randombossprize.elements().(@id == id)[0];
            if(int(xml.@belly) != 0)
            {
               data.belly += int(xml.@belly);
            }
            if(int(xml.@experience) != 0)
            {
               data.experience += int(xml.@experience);
            }
            if(int(xml.@prestige) != 0)
            {
               data.prestige += int(xml.@prestige);
            }
            if(int(xml.@energystone) != 0)
            {
               data.energystone += int(xml.@energystone);
            }
            if(int(xml.@elementsstone) != 0)
            {
               data.elementsstone += int(xml.@elementsstone);
            }
            if(int(xml.@starbagan) != 0)
            {
               data.starbagan += int(xml.@starbagan);
            }
            if(int(xml.@gold) != 0)
            {
               data.gold += int(xml.@gold);
            }
            if(String(xml.@item) != "")
            {
               data.item.push(String(xml.@item));
            }
         }
         txtArr = [];
         if(int(data.belly) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.76"),int(data.belly * level)));
         }
         if(int(data.experience) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.77"),int(data.experience * level)));
         }
         if(int(data.prestige) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.78"),int(data.prestige * 1)));
         }
         if(int(data.energystone) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.79"),int(data.energystone * 1)));
         }
         if(int(data.elementsstone) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.80"),int(data.elementsstone * 1)));
         }
         if(int(data.starbagan) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.81"),int(data.starbagan * 1)));
         }
         if(int(data.gold) != 0)
         {
            txtArr.push(StringUtil.substitute(Globalization.getString("battle.82"),int(data.gold * 1)));
         }
         if(data.item.length)
         {
            dic = new Dictionary();
            for each(one in data.item)
            {
               arr = one.split("|");
               if(!dic[int(arr[0])])
               {
                  dic[int(arr[0])] = 0;
               }
               dic[int(arr[0])] = dic[int(arr[0])] + int(arr[1]);
            }
            for(oneKey1 in dic)
            {
               oneKey = int(oneKey1);
               oneValue = int(dic[oneKey]);
               it = ItemManager.getInstance().getItemTemplate(String(oneKey));
               if(int(oneValue) == 1)
               {
                  txtArr.push(it.name);
               }
               else
               {
                  txtArr.push(StringUtil.substitute("{0}×{1}",it.name,oneValue));
               }
            }
         }
         return txtArr.join("、");
      }
   }
}

